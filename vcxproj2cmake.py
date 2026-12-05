#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
vcxproj2cmake.py -- convert standalone Visual Studio .vcxproj files (no .sln
needed) into CMakeLists.txt files that configure on macOS and GNU/Linux.

Pure Python 3.8+ standard library; no pip installs needed.

Usage
-----
  vcxproj2cmake.py path/to/foo.vcxproj                  # writes path/to/CMakeLists.txt
  vcxproj2cmake.py -o - foo.vcxproj                     # print to stdout
  vcxproj2cmake.py libA/libA.vcxproj app/app.vcxproj --top .   # several projects + top-level CMakeLists.txt
  vcxproj2cmake.py some_dir/                            # find every *.vcxproj below some_dir
  vcxproj2cmake.py CmdSella/CmdSella.vcxproj            # also converts ../SellaLib (ProjectReference) and
                                                        # wires it in with add_subdirectory() automatically
Dependencies on other projects are found two ways: <ProjectReference> entries, and
-- when there is no reference -- library names in AdditionalDependencies (SellaLib.lib,
$(OutDir)SellaLib.lib, SellaLib_d.lib ...) matched against the other .vcxproj files under
$(SolutionDir) (auto-detected when there is no .sln; override with --solution-dir).
  vcxproj2cmake.py --platform x64 --force foo.vcxproj   # choose platform / overwrite

What it translates
------------------
  * ConfigurationType (Application / DynamicLibrary / StaticLibrary)
  * ClCompile / ClInclude / ResourceCompile items (wildcards expanded, per-file
    ExcludedFromBuild, per-file preprocessor definitions, CompileAs)
  * Include dirs (the project directory itself is added first, as VS does; see
    --no-project-dir-include), preprocessor definitions, compile/link options, libraries,
    library dirs -- common settings are emitted once, per-configuration
    differences use $<CONFIG:...> generator expressions
  * LanguageStandard (C++/C), OpenMP, TargetName, ProjectReference
  * Local .props files that are Import-ed
  * MSBuild macros ($(ProjectDir), $(Configuration), $(SolutionDir), ...)
  * Windows-only pieces (system .lib files, WIN32/_WINDOWS-style defines,
    dllmain.cpp, .rc files, MSVC /flags) are fenced with if(WIN32)/if(MSVC)
  * File-name case mismatches (the classic macOS-works/Linux-fails problem)
    are detected and fixed to the real on-disk spelling.

Things it cannot translate are left as "TODO(vcxproj2cmake)" comments in the
output and listed on stderr: custom build steps, MIDL, MASM, CLR/C++-CLI,
MFC/ATL, .def files, precompiled headers (sources just compile normally, which
is correct because stdafx.h is still #included), forced includes, etc.
"""
import argparse
import glob
import os
import re
import sys
import xml.etree.ElementTree as ET
from collections import OrderedDict, defaultdict

# ----------------------------------------------------------------------------
# Tables
# ----------------------------------------------------------------------------
WIN_LIBS = {
    "kernel32", "user32", "gdi32", "winspool", "comdlg32", "advapi32", "shell32",
    "ole32", "oleaut32", "uuid", "odbc32", "odbccp32", "ws2_32", "wsock32",
    "winmm", "comctl32", "imm32", "version", "shlwapi", "psapi", "setupapi",
    "iphlpapi", "crypt32", "wininet", "winhttp", "rpcrt4", "secur32", "dbghelp",
    "d3d9", "d3d11", "dxgi", "d3dcompiler", "opengl32", "glu32", "ntdll",
    "bcrypt", "ncrypt", "userenv", "wtsapi32", "netapi32", "mswsock", "msvcrt",
    "libcmt", "libcmtd", "msvcrtd", "oldnames", "legacy_stdio_definitions",
    "windowscodecs", "dwmapi", "uxtheme", "propsys", "shcore", "mpr", "comsuppw",
    "delayimp",
}
WIN_DEFS = {
    "WIN32", "_WIN32", "WIN64", "_WIN64", "_WINDOWS", "_CONSOLE", "_USRDLL",
    "_WINDLL", "_LIB", "UNICODE", "_UNICODE", "NOMINMAX", "WIN32_LEAN_AND_MEAN",
    "_CRT_SECURE_NO_WARNINGS", "_CRT_NONSTDC_NO_WARNINGS", "_SCL_SECURE_NO_WARNINGS",
    "_WINSOCK_DEPRECATED_NO_WARNINGS", "_CRT_SECURE_NO_DEPRECATE", "STRICT",
    "_ATL_NO_AUTOMATIC_NAMESPACE", "_AFXDLL", "__WXMSW__",
}
DROP_DEFS = {"_DEBUG", "NDEBUG"}   # CMake's build types supply NDEBUG itself
DROP_MACROS = {
    "IncludePath", "LibraryPath", "ExecutablePath", "ReferencePath", "SourcePath",
    "ExcludePath", "LinkLibraryDependencies", "VCInstallDir", "VSInstallDir",
    "VCToolsInstallDir", "WindowsSdkDir", "WindowsSDKDir", "VCTargetsPath",
    "DevEnvDir", "NETFXKitsDir", "UniversalCRT_IncludePath",
    "WindowsSDK_IncludePath", "WindowsSDK_LibraryPath_x86",
    "WindowsSDK_LibraryPath_x64", "VC_IncludePath", "VC_LibraryPath_x86",
    "VC_LibraryPath_x64", "FrameworkSDKDir", "VCIDEInstallDir",
}
SRC_LANG = {".c": "C", ".cpp": "CXX", ".cc": "CXX", ".cxx": "CXX", ".c++": "CXX",
            ".cu": "CUDA"}
WIN_ONLY_SRC = re.compile(r"(^|/)dllmain\.(c|cpp|cc|cxx)$", re.I)
UNSUPPORTED_ITEMS = {"CustomBuild", "Midl", "MASM", "NASM", "CudaCompile", "Xsd",
                     "FxCompile", "ClangCompile", "CustomBuildStep"}
NOTABLE_CL = {"ForcedIncludeFiles", "CompileAsManaged", "AdditionalUsingDirectories",
              "UseFullPaths"}
CONFIG_KNOWN = {"debug", "release", "relwithdebinfo", "minsizerel"}

WARNINGS = []


def warn(msg):
    if msg not in WARNINGS:
        WARNINGS.append(msg)


# ----------------------------------------------------------------------------
# Small helpers
# ----------------------------------------------------------------------------
def q(s):
    """Quote a CMake argument only when needed."""
    if s and re.fullmatch(r"[\w./+\-:=@${}<>,%*]*", s):
        return s
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def split_list(v):
    out = []
    for x in (v or "").split(";"):
        x = x.strip()
        if x and not re.fullmatch(r"%\(\w+\)", x):
            out.append(x)
    return out


def dedupe(seq):
    seen, out = set(), []
    for x in seq:
        if x not in seen:
            seen.add(x)
            out.append(x)
    return out


def truthy(v):
    return (v or "").strip().lower() == "true"


def parse_cond(cond):
    """Return (ok, configuration|None, platform|None)."""
    if not cond or not cond.strip():
        return True, None, None
    m = re.fullmatch(r"\s*'\$\(Configuration\)\|\$\(Platform\)'\s*==\s*'([^|']*)\|([^']*)'\s*", cond)
    if m:
        return True, m.group(1), m.group(2)
    m = re.fullmatch(r"\s*'\$\(Configuration\)'\s*==\s*'([^']*)'\s*", cond)
    if m:
        return True, m.group(1), None
    m = re.fullmatch(r"\s*'\$\(Platform\)'\s*==\s*'([^']*)'\s*", cond)
    if m:
        return True, None, m.group(1)
    return False, None, None


def strip_ns(root):
    for e in root.iter():
        if isinstance(e.tag, str) and "}" in e.tag:
            e.tag = e.tag.split("}", 1)[1]


def resolve_case(base, rel):
    """Map rel (forward slashes) onto the real on-disk spelling below base.
    Returns (real_rel, changed) or (None, False) if it does not exist."""
    cur, out, changed = base, [], False
    for part in rel.split("/"):
        if part in ("", "."):
            continue
        if part == "..":
            cur = os.path.normpath(os.path.join(cur, ".."))
            out.append("..")
            continue
        try:
            names = os.listdir(cur)
        except OSError:
            return None, False
        if part in names:
            real = part
        else:
            m = [n for n in names if n.lower() == part.lower()]
            if not m:
                return None, False
            real, changed = m[0], True
        out.append(real)
        cur = os.path.join(cur, real)
    return "/".join(out), changed


# ----------------------------------------------------------------------------
# Project model
# ----------------------------------------------------------------------------
class Proj:
    def __init__(self, path, platform=None, solution_dir=None):
        self.path = os.path.abspath(path)
        self.dir = os.path.dirname(self.path)
        self.name = os.path.splitext(os.path.basename(path))[0]
        self.rel_solution_dir = solution_dir or "."
        self.auto_sol = solution_dir is None
        self.dropped = set()     # lower-case lib names replaced by a project dependency
        self.uses_solution_dir = False
        self.want_platform = platform
        self.project_dir_include = True      # add ${CMAKE_CURRENT_SOURCE_DIR}/. like VS does
        self.platform = platform
        self.configs = []
        self.platforms = []
        self.ctype = {}                       # cfg -> type
        self.tname = {}                       # cfg -> TargetName
        self.st = defaultdict(lambda: defaultdict(list))   # cfg -> key -> list
        self.sc = defaultdict(dict)                        # cfg -> key -> scalar
        self.sources = OrderedDict()          # rel path -> info
        self.headers = OrderedDict()
        self.resources = []
        self.refs = []                        # (abs path, name)
        self.todo = []
        self.target = None
        self._imported = set()

    # ---- loading ----------------------------------------------------------
    def load(self):
        root = ET.parse(self.path).getroot()
        strip_ns(root)
        self._prescan(root)
        if self.auto_sol:
            self._detect_solution_dir(root)
        self._walk(root, self.path)
        if not self.configs:
            seen = [c for c in list(self.st) + list(self.sc) if c]
            self.configs = dedupe(seen)
        self.target = re.sub(r"[^A-Za-z0-9_.+\-]", "_", self.sc[None].get("projname") or self.name)

    def _prescan(self, root):
        for pc in root.iter("ProjectConfiguration"):
            cfg = (pc.findtext("Configuration") or "").strip()
            plat = (pc.findtext("Platform") or "").strip()
            if cfg:
                self.configs.append(cfg)
            if plat:
                self.platforms.append(plat)
        self.configs = dedupe(self.configs)
        self.platforms = dedupe(self.platforms)
        if not self.platform:
            for pref in ("x64", "Win32"):
                if pref in self.platforms:
                    self.platform = pref
                    break
            else:
                self.platform = self.platforms[0] if self.platforms else None
        for pg in root.iter("PropertyGroup"):
            if pg.get("Label") == "Globals":
                pn = (pg.findtext("ProjectName") or pg.findtext("RootNamespace") or "").strip()
                if pn and "$(" not in pn:
                    self.sc[None]["projname"] = pn

    def _detect_solution_dir(self, root):
        """No .sln: guess $(SolutionDir) as the ancestor directory under which the
        paths written as $(SolutionDir)<something> actually exist."""
        texts = [e.text or "" for e in root.iter()] + [v for e in root.iter() for v in e.attrib.values()]
        pieces = []
        for t in texts:
            for part in t.split(";"):
                if "$(SolutionDir)" in part:
                    rest = part.split("$(SolutionDir)", 1)[1].replace("\\", "/").lstrip("/")
                    rest = rest.split("$(", 1)[0].rstrip("/")
                    if rest:
                        pieces.append(rest)
        if not pieces:
            return
        best, best_d = 0, 0
        for d in range(0, 6):
            base = os.path.normpath(os.path.join(self.dir, *([".."] * d)))
            score = sum(1 for r in pieces if resolve_case(base, r)[0] is not None)
            if score > best:
                best, best_d = score, d
        if best_d:
            self.rel_solution_dir = "/".join([".."] * best_d)
            warn("%s: $(SolutionDir) guessed as %s (override with --solution-dir)" %
                 (self.name, self.rel_solution_dir))

    def _cond(self, *conds):
        cfg = plat = None
        for c in conds:
            ok, cf, pl = parse_cond(c)
            if not ok:
                warn("%s: unsupported Condition skipped: %s" % (os.path.basename(self.path), c))
                return None
            cfg = cf or cfg
            plat = pl or plat
        if plat and self.platform and plat != self.platform:
            return None
        return (cfg,)

    # ---- macro / path expansion --------------------------------------------
    def expand(self, s, path=False):
        """Expand MSBuild macros. Returns None if the item should be dropped."""
        dropped = []

        def sub(m):
            n = m.group(1)
            if n in DROP_MACROS:
                dropped.append(n)
                return ""
            if n in ("ProjectDir", "MSBuildProjectDirectory", "MSBuildThisFileDirectory"):
                return "${CMAKE_CURRENT_SOURCE_DIR}/"
            if n == "SolutionDir":
                self.uses_solution_dir = True
                return "${VCX_SOLUTION_DIR}/"
            if n == "Configuration":
                return "$<CONFIG>"
            if n in ("ProjectName", "TargetName"):
                return self.target or self.name
            if n in ("OutDir", "IntDir"):
                return "${CMAKE_CURRENT_BINARY_DIR}/"
            warn("%s: unknown macro $(%s) -> $ENV{%s} (set it in the environment)"
                 % (os.path.basename(self.path), n, n))
            return "$ENV{%s}" % n
        s = re.sub(r"\$\((\w+)\)", sub, s)
        if dropped:
            return None
        if path:
            s = s.replace("\\", "/")
            s = re.sub(r"(?<!:)/{2,}", "/", s)
            if re.match(r"^[A-Za-z]:/", s):
                warn("%s: absolute Windows path kept as-is: %s" % (os.path.basename(self.path), s))
            elif not (s.startswith("/") or s.startswith("${") or s.startswith("$<")
                      or s.startswith("$ENV") or s.startswith("~")):
                s = "${CMAKE_CURRENT_SOURCE_DIR}/" + s
        return s

    # ---- settings storage ---------------------------------------------------
    def add(self, cfg, key, items):
        self.st[cfg][key].extend(items)

    def setv(self, cfg, key, val):
        self.sc[cfg][key] = val

    # ---- walking ------------------------------------------------------------
    def _walk(self, root, path):
        for el in root:
            t = el.tag
            if t == "Import":
                self._import(el)
            elif t == "ImportGroup":
                for im in el.findall("Import"):
                    self._import(im)
            elif t == "PropertyGroup":
                self._propgroup(el)
            elif t == "ItemDefinitionGroup":
                self._itemdef(el)
            elif t == "ItemGroup":
                self._itemgroup(el)

    def _import(self, el):
        proj = el.get("Project", "")
        if "$(VCTargetsPath)" in proj or "Microsoft." in proj or "$(UserRootDir)" in proj:
            return
        proj = proj.replace("$(MSBuildThisFileDirectory)", "").replace("$(ProjectDir)", "")
        proj = proj.replace("\\", "/")
        full = os.path.normpath(os.path.join(self.dir, proj))
        if not proj.lower().endswith((".props", ".targets")) or "$(" in proj:
            return
        if full in self._imported:
            return
        if os.path.isfile(full):
            self._imported.add(full)
            r = ET.parse(full).getroot()
            strip_ns(r)
            self._walk(r, full)
        else:
            warn("%s: imported file not found: %s" % (os.path.basename(self.path), proj))

    def _propgroup(self, pg):
        for el in pg:
            c = self._cond(pg.get("Condition"), el.get("Condition"))
            if c is None:
                continue
            cfg, v, n = c[0], (el.text or "").strip(), el.tag
            if n == "ConfigurationType":
                self.ctype[cfg] = v
            elif n == "TargetName":
                x = self.expand(v)
                if x:
                    self.tname[cfg] = x
            elif n == "IncludePath":
                self.add(cfg, "inc", [x for x in (self.expand(i, True) for i in split_list(v)) if x])
            elif n == "LibraryPath":
                self.add(cfg, "libdirs", [x for x in (self.expand(i, True) for i in split_list(v)) if x])
            elif n in ("UseOfMfc", "UseOfAtl") and v.lower() not in ("false", ""):
                warn("%s: MFC/ATL (%s=%s) has no portable equivalent" % (self.name, n, v))
            elif n == "CLRSupport" and v.lower() not in ("false", ""):
                warn("%s: C++/CLI (CLRSupport) is not portable" % self.name)

    def _itemdef(self, grp):
        for tool in grp:
            for opt in tool:
                c = self._cond(grp.get("Condition"), tool.get("Condition"), opt.get("Condition"))
                if c is None:
                    continue
                cfg, v, n, tt = c[0], (opt.text or "").strip(), opt.tag, tool.tag
                if tt == "ClCompile":
                    if n == "AdditionalIncludeDirectories":
                        self.add(cfg, "inc", [x for x in (self.expand(i, True) for i in split_list(v)) if x])
                    elif n == "PreprocessorDefinitions":
                        self.add(cfg, "defs", split_list(v))
                    elif n == "AdditionalOptions":
                        self.add(cfg, "opts", [o for o in v.split() if not o.startswith("%(")])
                    elif n == "LanguageStandard":
                        self.setv(cfg, "cxxstd", v)
                    elif n == "LanguageStandard_C":
                        self.setv(cfg, "cstd", v)
                    elif n == "WarningLevel":
                        self.setv(cfg, "warn", v)
                    elif n == "DisableSpecificWarnings":
                        self.add(cfg, "nowarn", [w for w in split_list(v) if w.isdigit()])
                    elif n == "OpenMPSupport":
                        if truthy(v):
                            self.setv(None, "openmp", True)
                    elif n in NOTABLE_CL and v:
                        warn("%s: %s is not translated (value: %s)" % (self.name, n, v))
                elif tt in ("Link", "Lib"):
                    if n == "AdditionalDependencies":
                        self.add(cfg, "libs", split_list(v))
                    elif n == "AdditionalLibraryDirectories":
                        self.add(cfg, "libdirs", [x for x in (self.expand(i, True) for i in split_list(v)) if x])
                    elif n == "SubSystem":
                        self.setv(cfg, "subsys", v)
                    elif n == "AdditionalOptions" and tt == "Link":
                        self.add(cfg, "lopts", [o for o in v.split() if not o.startswith("%(")])
                    elif n == "ModuleDefinitionFile" and v:
                        warn("%s: .def file '%s' ignored (MSVC only)" % (self.name, v))

    def _itemgroup(self, grp):
        for it in grp:
            t, inc = it.tag, it.get("Include")
            if t == "ProjectConfiguration" or not inc:
                continue
            c = self._cond(grp.get("Condition"), it.get("Condition"))
            if c is None:
                continue
            if t in ("ClCompile", "ClInclude", "ResourceCompile"):
                self._file_item(t, it, inc)
            elif t == "ProjectReference":
                p = (inc.replace("$(SolutionDir)", self.rel_solution_dir + "/")
                        .replace("$(ProjectDir)", "").replace("\\", "/"))
                nm = (it.findtext("Name") or os.path.splitext(os.path.basename(p))[0]).strip()
                real, changed = resolve_case(self.dir, p)
                if real is None:
                    warn("%s: referenced project not found on disk: %s" % (self.name, p))
                    real = p
                elif changed:
                    warn("%s: case fixed for Linux: %s -> %s" % (self.name, p, real))
                self.refs.append((os.path.normpath(os.path.join(self.dir, real)), nm))
            elif t in UNSUPPORTED_ITEMS:
                warn("%s: %s item '%s' not translated" % (self.name, t, inc))

    def _file_item(self, kind, it, inc):
        e = self.expand(inc, False)
        if e is None:
            return
        e = e.replace("${CMAKE_CURRENT_SOURCE_DIR}/", "").replace("\\", "/")
        if re.match(r"^[A-Za-z]:/", e) or e.startswith("/"):
            rels = [e]
        elif any(ch in e for ch in "*?["):
            hits = sorted(glob.glob(os.path.join(self.dir, e), recursive=True))
            rels = [os.path.relpath(h, self.dir).replace(os.sep, "/") for h in hits if os.path.isfile(h)]
            if not rels:
                warn("%s: wildcard matched nothing: %s" % (self.name, inc))
        else:
            rels = [e]
        for rel in rels:
            real, changed = resolve_case(self.dir, rel) if not os.path.isabs(rel) else (rel, False)
            info = {"orig": rel, "path": real, "excl": set(), "excl_all": False,
                    "defs": [], "lang": None}
            if real is None:
                warn("%s: file not found, left as comment: %s" % (self.name, rel))
                info["path"] = None
            elif changed:
                warn("%s: case fixed for Linux: %s -> %s" % (self.name, rel, real))
            for opt in it:
                c = self._cond(opt.get("Condition"))
                if c is None:
                    continue
                v = (opt.text or "").strip()
                if opt.tag == "ExcludedFromBuild" and truthy(v):
                    if c[0] is None:
                        info["excl_all"] = True
                    else:
                        info["excl"].add(c[0])
                elif opt.tag == "PreprocessorDefinitions":
                    info["defs"] += split_list(v)
                elif opt.tag == "CompileAs":
                    info["lang"] = {"CompileAsC": "C", "CompileAsCpp": "CXX"}.get(v)
                elif opt.tag in ("AdditionalIncludeDirectories", "AdditionalOptions") and v \
                        and not re.fullmatch(r"(%\(\w+\);?)+", v):
                    warn("%s: per-file %s on %s not translated" % (self.name, opt.tag, rel))
            key = info["path"] or rel
            target = {"ClCompile": self.sources, "ClInclude": self.headers}.get(kind)
            if kind == "ResourceCompile":
                if info["path"]:
                    self.resources.append(info["path"])
            else:
                target[key] = info

    # ---- queries -------------------------------------------------------------
    def collapse(self, key, pred=None):
        """-> (common_items, {cfg: specific_items})"""
        pred = pred or (lambda x: True)
        cfgs = self.configs
        glob_items = list(self.st[None][key])
        if not cfgs:
            return dedupe([x for x in glob_items if pred(x)]), {}
        per = {c: dedupe([x for x in glob_items + self.st[c][key] if pred(x)]) for c in cfgs}
        common = [x for x in per[cfgs[0]] if all(x in per[c] for c in cfgs)]
        spec = OrderedDict((c, [x for x in per[c] if x not in common]) for c in cfgs)
        return common, OrderedDict((c, v) for c, v in spec.items() if v)

    def scalar(self, key):
        vals = [self.sc[c][key] for c in self.configs if key in self.sc[c]]
        if key in self.sc[None]:
            vals.insert(0, self.sc[None][key])
        if not vals:
            return None
        if len(set(vals)) > 1:
            warn("%s: %s differs between configurations (%s); using %s" %
                 (self.name, key, ", ".join(sorted(set(vals))), vals[-1]))
        return vals[-1]

    def project_type(self):
        vals = [self.ctype[c] for c in self.configs if c in self.ctype]
        if None in self.ctype:
            vals.append(self.ctype[None])
        if not vals:
            return "Application"
        return max(set(vals), key=vals.count)


# ----------------------------------------------------------------------------
# CMake generation
# ----------------------------------------------------------------------------
def emit(L, cmd, tgt, vis, res, indent=""):
    common, spec = res
    items = list(common)
    for c, v in spec.items():
        items += ["$<$<CONFIG:%s>:%s>" % (c, x) for x in v]
    if not items:
        return False
    L.append("%s%s(%s %s" % (indent, cmd, tgt, vis))
    L.extend("%s    %s" % (indent, q(i)) for i in items)
    L.append("%s)" % indent)
    return True


def fenced(L, cond, build):
    tmp = []
    build(tmp)
    if tmp:
        L.append("if(%s)" % cond)
        L.extend("  " + x if x else x for x in tmp)
        L.append("endif()")
        L.append("")


def libname(x):
    return re.sub(r"\.lib$", "", x, flags=re.I)


def lib_base(x):
    """File-name part of a library item, e.g. '$(OutDir)Foo.lib' or '..\\x\\Foo.lib' -> 'Foo'."""
    base = x.replace("\\", "/").split("/")[-1]
    return libname(re.sub(r"^(\$\(\w+\))+", "", base))


LIB_TYPES = ("StaticLibrary", "DynamicLibrary")
LIB_SUFFIXES = ("_d", "-d", "_debug", "_dbg")


def lib_variants(n):
    v = [n]
    for sfx in LIB_SUFFIXES:
        if n.lower().endswith(sfx) and len(n) > len(sfx):
            v.append(n[:-len(sfx)])
    return v


def lib_candidates(p):
    c, spec = p.collapse("libs")
    out = []
    for x in c + sum(spec.values(), []):
        n = lib_base(x)
        if n and "$(" not in n and n.lower() not in WIN_LIBS:
            out.append(n)
    return dedupe(out)


def out_names(q):
    names = {q.target.lower(), q.name.lower()}
    names.update(v.lower() for v in q.tname.values())
    return names


def scan_vcxproj(root, depth=4, cap=500):
    skip = {"node_modules", "obj", "build", "cmake-build-debug"}
    root = os.path.abspath(root)
    base = root.rstrip(os.sep).count(os.sep)
    found = []
    for dp, dn, fn in os.walk(root):
        dn[:] = sorted(d for d in dn if d not in skip and not d.startswith("."))
        if dp.count(os.sep) - base >= depth:
            dn[:] = []
        found += [os.path.join(dp, x) for x in sorted(fn) if x.lower().endswith(".vcxproj")]
        if len(found) > cap:
            break
    return found


def generate(p, converted):
    tgt, L = p.target, []
    a = L.append
    typ = p.project_type()

    srcs = [i for i in p.sources.values()]
    live = []
    for i in srcs:
        if i["path"] is None:
            continue
        if i["excl_all"] or (p.configs and set(p.configs) <= i["excl"]):
            continue
        if i["excl"]:
            warn("%s: %s excluded in only some configs; it is built in all" % (p.name, i["path"]))
        live.append(i)
    langs = []
    for i in live:
        lg = i["lang"] or SRC_LANG.get(os.path.splitext(i["path"])[1].lower())
        if lg and lg not in langs:
            langs.append(lg)
    if "CUDA" in langs:
        warn("%s: CUDA sources present; check enable_language(CUDA) / toolkit" % p.name)
    if not langs:
        langs = ["CXX"]
    langs.sort(key=lambda x: ["C", "CXX", "CUDA"].index(x) if x in ("C", "CXX", "CUDA") else 9)

    a("# Generated by vcxproj2cmake.py from %s" % os.path.basename(p.path))
    a("# Review every TODO(vcxproj2cmake) comment before relying on this file.")
    a("cmake_minimum_required(VERSION 3.16)")
    a("project(%s LANGUAGES %s)" % (tgt, " ".join(langs)))
    a("")
    a("if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)")
    a('  set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)')
    a("endif()")
    a("")
    if p.uses_solution_dir:
        a('get_filename_component(VCX_SOLUTION_DIR "${CMAKE_CURRENT_SOURCE_DIR}/%s" ABSOLUTE)' %
          p.rel_solution_dir)
        a("")

    for path, nm in p.refs:
        if path in converted:
            r = converted[path]
            rel = os.path.relpath(r.dir, p.dir).replace(os.sep, "/")
            a("# Project reference: %s" % r.target)
            a("if(NOT TARGET %s)" % r.target)
            a('  add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/%s" "${CMAKE_CURRENT_BINARY_DIR}/ref_%s")'
              % (rel, r.target))
            a("endif()")
            a("")

    odd = [c for c in p.configs if c.lower() not in CONFIG_KNOWN]
    if odd:
        a("# NOTE: custom configuration name(s) %s -- with single-config generators pass" % ", ".join(odd))
        a("#       -DCMAKE_BUILD_TYPE=<name> so the $<CONFIG:...> expressions below match.")
        a("")

    # sources
    cpp_files = [i["path"] for i in live if not WIN_ONLY_SRC.search(i["path"])]
    win_files = [i["path"] for i in live if WIN_ONLY_SRC.search(i["path"])]
    hdrs = [i["path"] for i in p.headers.values() if i["path"] and not i["excl_all"]]
    kind = {"Application": "add_executable", "DynamicLibrary": "add_library",
            "StaticLibrary": "add_library"}.get(typ)
    if kind is None:
        warn("%s: ConfigurationType '%s' unsupported; emitted as a static library" % (p.name, typ))
        kind = "add_library"
        typ = "StaticLibrary"
    libtype = {"DynamicLibrary": " SHARED", "StaticLibrary": " STATIC"}.get(typ, "")
    a("%s(%s%s" % (kind, tgt, libtype))
    for f in cpp_files + hdrs:
        a("    " + q(f))
    a(")")
    a("")
    for i in srcs:
        if i["path"] is None:
            a("# TODO(vcxproj2cmake): missing on disk, not added: %s" % i["orig"])
    if win_files or p.resources:
        a("if(WIN32)")
        if p.resources:
            a("  enable_language(RC)")
        a("  target_sources(%s PRIVATE" % tgt)
        for f in win_files + p.resources:
            a("      " + q(f))
        a("  )")
        a("endif()")
        a("")

    # per-file properties
    for i in live:
        props = []
        if i["defs"]:
            props.append("COMPILE_DEFINITIONS " + q(";".join(
                d for d in i["defs"] if d.split("=")[0] not in WIN_DEFS | DROP_DEFS)))
        if i["lang"]:
            props.append("LANGUAGE " + i["lang"])
        props = [x for x in props if not x.endswith('""') and x != "COMPILE_DEFINITIONS "]
        if props:
            a("set_source_files_properties(%s PROPERTIES %s)" % (q(i["path"]), " ".join(props)))
    a("")

    # output name
    tn = p.tname.get(None) or next((p.tname[c] for c in p.configs if c in p.tname), None)
    if tn and tn != tgt:
        a("set_target_properties(%s PROPERTIES OUTPUT_NAME %s)" % (tgt, q(tn)))
        a("")
    if typ in ("StaticLibrary", "DynamicLibrary"):
        a("set_target_properties(%s PROPERTIES POSITION_INDEPENDENT_CODE ON)" % tgt)
        if typ == "DynamicLibrary":
            a("if(WIN32)")
            a("  set_target_properties(%s PROPERTIES WINDOWS_EXPORT_ALL_SYMBOLS ON)" % tgt)
            a("endif()")
        a("")

    # language standards
    props = []
    cx = {"stdcpp11": "11", "stdcpp14": "14", "stdcpp17": "17", "stdcpp20": "20",
          "stdcpp23": "23", "stdcpplatest": "23", "stdcpp23preview": "23"}.get(p.scalar("cxxstd") or "")
    cs = {"stdc11": "11", "stdc17": "17", "stdc23": "23"}.get(p.scalar("cstd") or "")
    if p.scalar("cxxstd") == "stdcpplatest":
        warn("%s: stdcpplatest mapped to C++23; lower it if your compiler is older" % p.name)
    if cx:
        props += ["CXX_STANDARD " + cx, "CXX_STANDARD_REQUIRED ON", "CXX_EXTENSIONS OFF"]
    if cs:
        props += ["C_STANDARD " + cs, "C_STANDARD_REQUIRED ON"]
    if props:
        a("set_target_properties(%s PROPERTIES %s)" % (tgt, " ".join(props)))
        a("")

    # include dirs
    inc_common, inc_spec = p.collapse("inc")
    if p.project_dir_include:
        # Visual Studio always searches the project directory; make that explicit.
        def _norm(x):
            x = re.sub(r"(/\.)+$", "/", x)
            return x.rstrip("/")
        pd = "${CMAKE_CURRENT_SOURCE_DIR}"
        if _norm(pd) not in {_norm(x) for x in inc_common}:
            inc_common = [pd + "/."] + inc_common
    if emit(L, "target_include_directories", tgt, "PRIVATE", (inc_common, inc_spec)):
        a("")

    # definitions
    emit(L, "target_compile_definitions", tgt, "PRIVATE", p.collapse(
        "defs", lambda x: x.split("=")[0] not in WIN_DEFS | DROP_DEFS))
    if L[-1] != "":
        a("")
    fenced(L, "WIN32", lambda t: emit(t, "target_compile_definitions", tgt, "PRIVATE",
                                       p.collapse("defs", lambda x: x.split("=")[0] in WIN_DEFS)))

    # warnings / options
    wl = p.scalar("warn") or ""
    if wl in ("Level3", "Level4", "EnableAllWarnings"):
        a("if(NOT MSVC)")
        a("  target_compile_options(%s PRIVATE -Wall%s)" % (tgt, " -Wextra" if wl != "Level3" else ""))
        a("endif()")
        a("")

    def msvc_opts(t):
        nw = p.collapse("nowarn")
        emit(t, "target_compile_options", tgt, "PRIVATE",
             ([ "/wd" + w for w in nw[0]], OrderedDict((c, ["/wd" + w for w in v]) for c, v in nw[1].items())))
        emit(t, "target_compile_options", tgt, "PRIVATE", p.collapse("opts"))
        emit(t, "target_link_options", tgt, "PRIVATE", p.collapse("lopts"))
    fenced(L, "MSVC", msvc_opts)

    # OpenMP
    if p.scalar("openmp"):
        for lg in [x for x in langs if x in ("C", "CXX")]:
            pass
        a("find_package(OpenMP)")
        a("if(OpenMP_FOUND)")
        for lg in [x for x in langs if x in ("C", "CXX")]:
            a("  target_link_libraries(%s PRIVATE OpenMP::OpenMP_%s)" % (tgt, lg))
        a("else()")
        a('  message(WARNING "OpenMP not found (macOS: brew install libomp, then '
          '-DOpenMP_ROOT=$(brew --prefix libomp))")')
        a("endif()")
        a("")

    # libraries
    def split_libs(pred):
        return p.collapse("libs", pred)
    ref_names = {n for _, n in p.refs}

    def plain(x):
        n = libname(x)
        return n.lower() not in WIN_LIBS and "/" not in n and "\\" not in n \
            and "$(" not in n and n not in ref_names and n.lower() not in p.dropped
    libs = split_libs(plain)
    libs = ([libname(x) for x in libs[0]],
            OrderedDict((c, [libname(x) for x in v]) for c, v in libs[1].items()))
    refs = []
    for path, nm in p.refs:
        refs.append(converted[path].target if path in converted else nm)
        if path not in converted:
            a("# TODO(vcxproj2cmake): referenced project '%s' (%s) was not converted together" %
              (nm, os.path.relpath(path, p.dir)))
    for x in p.collapse("libs")[0] + sum(p.collapse("libs")[1].values(), []):
        if ("/" in x or "\\" in x or "$(" in x) and lib_base(x).lower() not in p.dropped:
            a("# TODO(vcxproj2cmake): library with path not translated: %s" % x)
    if refs:
        a("target_link_libraries(%s PUBLIC %s)" % (tgt, " ".join(dedupe(refs))))
    emit(L, "target_link_libraries", tgt, "PRIVATE", libs)
    emit(L, "target_link_directories", tgt, "PRIVATE", p.collapse("libdirs"))
    wl_ = p.collapse("libs", lambda x: libname(x).lower() in WIN_LIBS)
    wl_ = ([libname(x) for x in wl_[0]],
           OrderedDict((c, [libname(x) for x in v]) for c, v in wl_[1].items()))
    a("")
    fenced(L, "WIN32", lambda t: emit(t, "target_link_libraries", tgt, "PRIVATE", wl_))

    if typ == "Application" and (p.scalar("subsys") or "").lower() == "windows":
        a("if(WIN32)")
        a("  set_target_properties(%s PROPERTIES WIN32_EXECUTABLE ON)" % tgt)
        a("endif()")
        a("")

    text = "\n".join(L)
    text = re.sub(r"\n{3,}", "\n\n", text).rstrip() + "\n"
    return text


def topo(projs):
    order, seen, by = [], set(), {p.path: p for p in projs}

    def visit(p):
        if p.path in seen:
            return
        seen.add(p.path)
        for r, _ in p.refs:
            if r in by:
                visit(by[r])
        order.append(p)
    for p in projs:
        visit(p)
    return order


def write(path, text, force):
    if path == "-":
        sys.stdout.write(text)
        return
    if os.path.exists(path) and not force:
        print("refusing to overwrite %s (use --force)" % path, file=sys.stderr)
        return
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    print("wrote %s" % path, file=sys.stderr)


def main(argv=None):
    ap = argparse.ArgumentParser(description="Convert .vcxproj files (no .sln needed) to CMakeLists.txt.")
    ap.add_argument("inputs", nargs="+", help=".vcxproj files or directories to search")
    ap.add_argument("-o", "--output", help="output file for a single project ('-' = stdout)")
    ap.add_argument("--top", metavar="DIR", help="also write DIR/CMakeLists.txt that add_subdirectory()s every project")
    ap.add_argument("--platform", help="MSBuild platform to translate (default: x64, else Win32, else first)")
    ap.add_argument("--solution-dir", default=None, help="where $(SolutionDir) points, relative to each project (default: auto-detected)")
    ap.add_argument("--no-follow", action="store_true",
                    help="do not auto-convert projects named in ProjectReference (default: follow them)")
    ap.add_argument("--no-project-dir-include", action="store_true",
                    help="do not add ${CMAKE_CURRENT_SOURCE_DIR}/. as the first target_include_directories "
                         "entry (default: add it, because Visual Studio always searches the project directory)")
    ap.add_argument("--force", action="store_true", help="overwrite existing CMakeLists.txt")
    args = ap.parse_args(argv)

    files = []
    for i in args.inputs:
        if os.path.isdir(i):
            for dp, dn, fn in os.walk(i):
                files += [os.path.join(dp, f) for f in sorted(fn) if f.lower().endswith(".vcxproj")]
        elif os.path.isfile(i):
            files.append(i)
        else:
            ap.error("not found: %s" % i)
    if not files:
        ap.error("no .vcxproj files found")
    if args.output and len(files) != 1:
        ap.error("-o needs exactly one project")

    projs = []
    for f in files:
        p = Proj(f, args.platform, args.solution_dir)
        p.project_dir_include = not args.no_project_dir_include
        p.load()
        projs.append(p)
    converted = {p.path: p for p in projs}
    queue = list(projs)
    scan_cache = {}

    def adopt(path, via):
        rp = Proj(path, args.platform, args.solution_dir)
        rp.project_dir_include = not args.no_project_dir_include
        rp.load()
        converted[rp.path] = rp
        projs.append(rp)
        queue.append(rp)
        print("following %s -> %s" % (via, os.path.relpath(path)), file=sys.stderr)

    def find_lib_project(cur, n):
        """Find the library project that produces <n>.lib (no ProjectReference needed)."""
        variants = {v.lower() for v in lib_variants(n)}
        for q in converted.values():
            if q.path != cur.path and q.project_type() in LIB_TYPES and out_names(q) & variants:
                return q.path
        root = os.path.normpath(os.path.join(cur.dir, cur.rel_solution_dir))
        if root not in scan_cache:
            scan_cache[root] = scan_vcxproj(root)
        files = sorted(scan_cache[root], key=lambda f: os.path.splitext(os.path.basename(f))[0].lower() not in variants)
        for f in files[:200]:
            f = os.path.abspath(f)
            if f == cur.path or f in converted:
                continue
            mark = len(WARNINGS)
            try:
                q = Proj(f, args.platform, args.solution_dir)
                q.load()
            except Exception:
                q = None
            del WARNINGS[mark:]
            if q and q.project_type() in LIB_TYPES and out_names(q) & variants:
                return q.path
        return None

    if not args.no_follow:
        while queue:
            cur = queue.pop(0)
            for path, nm in list(cur.refs):
                if path not in converted and os.path.isfile(path):
                    adopt(path, "%s (ProjectReference)" % cur.name)
            have = {r[0] for r in cur.refs}
            for n in lib_candidates(cur):
                if n.lower() in cur.dropped:
                    continue
                path = find_lib_project(cur, n)
                if not path:
                    continue
                if path not in converted:
                    adopt(path, "%s (links %s.lib)" % (cur.name, n))
                cur.dropped.update(v.lower() for v in lib_variants(n))
                if path not in have:
                    cur.refs.append((path, converted[path].name))
                    have.add(path)
                    warn("%s: linked %s.lib -> project %s (inferred from the library name)" %
                         (cur.name, n, converted[path].name))
            ref_names = {nm.lower() for _, nm in cur.refs}
            loose = [n for n in lib_candidates(cur) if n.lower() not in cur.dropped and n.lower() not in ref_names]
            if loose:
                warn("%s: libraries not matched to any project (assumed external): %s" %
                     (cur.name, ", ".join(loose)))
    names = defaultdict(list)
    for p in projs:
        names[p.target].append(p.path)
    for n, ps in names.items():
        if len(ps) > 1:
            warn("duplicate target name '%s' in: %s" % (n, ", ".join(ps)))

    for p in projs:
        text = generate(p, converted)
        out = args.output or os.path.join(p.dir, "CMakeLists.txt")
        write(out, text, args.force)

    if args.top:
        top = os.path.abspath(args.top)
        os.makedirs(top, exist_ok=True)
        L = ["cmake_minimum_required(VERSION 3.16)",
             "project(%s LANGUAGES C CXX)" % re.sub(r"\W", "_", os.path.basename(top) or "top"), ""]
        for p in topo(projs):
            rel = os.path.relpath(p.dir, top).replace(os.sep, "/")
            if rel == ".":
                continue
            if rel.startswith(".."):
                L.append("add_subdirectory(%s %s)" % (q(rel), q("${CMAKE_BINARY_DIR}/ext_" + p.target)))
            else:
                L.append("add_subdirectory(%s)" % q(rel))
        write(os.path.join(top, "CMakeLists.txt"), "\n".join(L) + "\n", args.force)

    if WARNINGS:
        print("\nNotes / things to review:", file=sys.stderr)
        for w in WARNINGS:
            print("  - " + w, file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())


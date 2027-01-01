# lrlweb

Put this directory next to a clone of LatticeRepLib (or pass SRC=/path/to/LatticeRepLib).
Both machines serve http://HOST/lrlweb/lrlweb.html and /cgi-bin/lrlweb.cgi.

## MacBook Pro (user mode)

    brew install httpd cmake python
    make programs
    make install

Once, in /opt/homebrew/etc/httpd/httpd.conf, uncomment the `LoadModule cgi_module` line
inside `<IfModule mpm_prefork_module>`, check that headers_module is loaded, and add:

    Include /opt/homebrew/etc/httpd/extra/lrlweb.conf

Then `brew services restart httpd` and open http://localhost:8080/lrlweb/lrlweb.html

## CentOS (production, viper)

    make programs
    sudo make install
    sudo apachectl configtest && sudo systemctl reload httpd

Needs a C++17 compiler and CMake 3.24 or later (`CMAKE=/path/to/cmake`; on CentOS 7 also devtoolset),
plus `semanage` if SELinux is on. Serve the site over HTTPS, as for SAUC.

SAUC's DEPLOYED_VERSION and shebang suggest viper may use an Apache from the cctbx_xfel
conda environment. If so, pass that server's CONFDIR, APACHEUSER and PYTHON to make.

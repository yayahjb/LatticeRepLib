!mod$ v1 sum:056037eb572a8a6b
module lexorder_mod
private::isdig
private::fold
contains
pure function isdig(c)
integer(4),intent(in)::c
logical(4)::isdig
end
pure function fold(c,dofold)
integer(4),intent(in)::c
logical(4),intent(in)::dofold
integer(4)::fold
end
pure function lexcmp(a,b,natural,nocase) result(r)
character(*,1),intent(in)::a
character(*,1),intent(in)::b
logical(4),intent(in),optional::natural
logical(4),intent(in),optional::nocase
integer(4)::r
end
end

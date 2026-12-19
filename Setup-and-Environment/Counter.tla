
---------------- MODULE Counter ----------------

VARIABLE flag

vars == <<flag>>

Init ==
    flag = FALSE

Next ==
    flag' = ~flag

Spec ==
    Init /\ [][Next]_vars

TypeOK ==
    flag \in BOOLEAN

=================================================

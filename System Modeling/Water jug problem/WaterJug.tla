
-------------------- MODULE WaterJug --------------------
EXTENDS Naturals

CONSTANTS CapacityA, CapacityB, Target

Min(a, b) ==
    IF a <= b THEN a ELSE b

VARIABLES jugA, jugB

vars == <<jugA, jugB>>

Init ==
    /\ jugA = 0
    /\ jugB = 0

TypeOK ==
    /\ jugA \in 0..CapacityA
    /\ jugB \in 0..CapacityB

WaterBound ==
    jugA + jugB <= CapacityA + CapacityB

FillA ==
    /\ jugA < CapacityA
    /\ jugA' = CapacityA
    /\ jugB' = jugB

FillB ==
    /\ jugB < CapacityB
    /\ jugA' = jugA
    /\ jugB' = CapacityB

EmptyA ==
    /\ jugA > 0
    /\ jugA' = 0
    /\ jugB' = jugB

EmptyB ==
    /\ jugB > 0
    /\ jugA' = jugA
    /\ jugB' = 0

PourAtoB ==
    /\ jugA > 0
    /\ jugB < CapacityB
    /\ LET amount == Min(jugA, CapacityB - jugB)
       IN
       /\ jugA' = jugA - amount
       /\ jugB' = jugB + amount

PourBtoA ==
    /\ jugB > 0
    /\ jugA < CapacityA
    /\ LET amount == Min(jugB, CapacityA - jugA)
       IN
       /\ jugA' = jugA + amount
       /\ jugB' = jugB - amount

Next ==
    \/ FillA
    \/ FillB
    \/ EmptyA
    \/ EmptyB
    \/ PourAtoB
    \/ PourBtoA

Spec ==
    Init /\ [][Next]_vars

Goal ==
    jugA = Target

GoalReached ==
    <>Goal

THEOREM Spec => []TypeOK

===========================================================

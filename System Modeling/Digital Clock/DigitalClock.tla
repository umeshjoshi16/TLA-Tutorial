
---- MODULE DigitalClock ----

EXTENDS Integers, TLC

VARIABLES hour, minute, second

vars == <<hour, minute, second>>

\* Initial state
Init ==
    /\ hour = 0
    /\ minute = 0
    /\ second = 0

\* Clock transition
Tick ==
    IF second < 59
    THEN
        /\ second' = second + 1
        /\ UNCHANGED <<hour, minute>>
    ELSE
        /\ second' = 0
        /\ IF minute < 59
           THEN
               /\ minute' = minute + 1
               /\ UNCHANGED hour
           ELSE
               /\ minute' = 0
               /\ hour' = (hour + 1) % 24

Next ==
    Tick

\* Type invariants
TypeOK ==
    /\ hour \in 0..23
    /\ minute \in 0..59
    /\ second \in 0..59

ValidHour ==
    hour \in 0..23

ValidMinute ==
    minute \in 0..59

ValidSecond ==
    second \in 0..59

\* Liveness properties
Progress ==
    <> (hour # 0 \/ minute # 0 \/ second # 0)

MinuteProgress ==
    <> (hour = 0 /\ minute = 1 /\ second = 0)

\* Rollover action
RolloverAction ==
    (hour = 23 /\ minute = 59 /\ second = 59)
    =>
    (hour' = 0 /\ minute' = 0 /\ second' = 0)

\* Complete specification
Spec ==
    /\ Init
    /\ [][Next]_vars
    /\ WF_vars(Next)

====

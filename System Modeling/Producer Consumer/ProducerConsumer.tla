
-------------------------- MODULE ProducerConsumer --------------------------

EXTENDS Naturals, Sequences

CONSTANT Capacity

VARIABLES buffer, produced, consumed

vars == <<buffer, produced, consumed>>

Items == {"A", "B", "C"}

Init ==
    /\ buffer = <<>>
    /\ produced = 0
    /\ consumed = 0

Producer ==
    /\ Len(buffer) < Capacity
    /\ produced < 3
    /\ \E item \in Items :
        /\ buffer' = Append(buffer, item)
        /\ produced' = produced + 1
        /\ consumed' = consumed

Consumer ==
    /\ Len(buffer) > 0
    /\ buffer' = Tail(buffer)
    /\ consumed' = consumed + 1
    /\ produced' = produced

Next ==
    \/ Producer
    \/ Consumer

Spec ==
    Init /\ [][Next]_vars

TypeOK ==
    /\ buffer \in Seq(Items)
    /\ produced \in Nat
    /\ consumed \in Nat

BufferBounded ==
    Len(buffer) <= Capacity

NoUnderflow ==
    consumed <= produced

ItemAccounting ==
    Len(buffer) = produced - consumed

=============================================================================

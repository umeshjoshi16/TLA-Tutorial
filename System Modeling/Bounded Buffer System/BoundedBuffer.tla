-------- MODULE BoundedBuffer ----
EXTENDS Naturals, Sequences

CONSTANT Capacity
VARIABLES buffer, enqueued, dequeued

vars==<<buffer, enqueued, dequeued>>
Items == {"A", "B", "C"}
Init==
    /\ buffer = <<>>
    /\ enqueued = 0
    /\ dequeued =0

Enqueue ==
    /\ Len(buffer) < Capacity
    /\ enqueued < 4
    /\ \E item \in Items :
        /\ buffer' = Append(buffer, item)
        /\ enqueued' = enqueued + 1
        /\ dequeued' = dequeued

Dequeue ==
    /\ Len(buffer) > 0
    /\ buffer' = Tail(buffer)
    /\ dequeued' = dequeued + 1
    /\ enqueued' = enqueued

Next ==
    \/ Enqueue
    \/ Dequeue

Spec ==
    Init /\ [][Next]_vars

TypeOK ==
    /\ buffer \in Seq(Items)
    /\ enqueued \in Nat
    /\ dequeued \in Nat

BufferBounded == 
    Len(buffer) <= Capacity

NoUnderflow ==
    dequeued <= enqueued

ItemAccounting ==
    Len(buffer) = enqueued - dequeued



====
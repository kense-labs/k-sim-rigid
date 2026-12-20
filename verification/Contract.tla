---- MODULE Contract ----
\* sync: 8efd792190d7b07ef54cf3f3c749587b3c31d70f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8efd792
\* anchor accepted: verification/model.k:5@8efd792
\* anchor post: verification/model.k:5@8efd792
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9}
Observed == {5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8efd792
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====

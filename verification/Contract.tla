---- MODULE Contract ----
\* sync: 283d8ae0bdc891686732d6702e17cea118239f15
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@283d8ae
\* anchor accepted: verification/model.k:5@283d8ae
\* anchor post: verification/model.k:5@283d8ae
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9}
Observed == {5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@283d8ae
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

---- MODULE Contract ----
\* sync: 9c2e8fe4a71e1c6824cb2d2f938b3fe20740c2f9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9c2e8fe
\* anchor accepted: verification/model.k:5@9c2e8fe
\* anchor post: verification/model.k:5@9c2e8fe
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9}
Observed == {5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9c2e8fe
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

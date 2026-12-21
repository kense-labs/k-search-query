---- MODULE Contract ----
\* sync: 83cf63423829f3add5b1c3a5a8a10190ea48db70
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@83cf634
\* anchor accepted: verification/model.k:5@83cf634
\* anchor post: verification/model.k:5@83cf634
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6}
Observed == {1,2,3,4,5,6}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@83cf634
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

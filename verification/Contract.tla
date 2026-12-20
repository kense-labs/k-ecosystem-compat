---- MODULE Contract ----
\* sync: f402c9fd3b8dc7f4d2c4f301b35449c2b110d717
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f402c9f
\* anchor accepted: verification/model.k:5@f402c9f
\* anchor post: verification/model.k:5@f402c9f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8,10,11,12}
Observed == {5,6,7,8,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f402c9f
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

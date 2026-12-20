---- MODULE Contract ----
\* sync: 65d68012d143c8d835c2f16be3732be17fc317ba
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@65d6801
\* anchor accepted: verification/model.k:5@65d6801
\* anchor post: verification/model.k:5@65d6801
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Observed == {2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@65d6801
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

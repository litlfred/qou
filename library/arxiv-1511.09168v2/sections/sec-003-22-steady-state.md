---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-003-22-steady-state
section_title: "Steady state"
section_number: 2.2
pages: 4-6
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
we consider from now on. Given a system size L and a sector S(m) there is a unique vector
| ¯PL(m)⟩ =
∑
σ ∈S(m)
P(σ )|σ⟩ (2.8)
MULTISPECIES TAZRP I 5
up to a normalization, called the steady state , which satisﬁes HTAZRP| ¯PL(m)⟩ = 0 hence is time-
independent. In what follows we will always take P(σ ) so that
∑
σ ∈S(m)
P(σ ) = # B(m)
holds, where # B(m) is given by (3.3) and (3.1). The unnormalized P(σ ) will be called the
steady state probability by abusing the terminology. The properly n ormalized one is equal to
Pnormalized(σ ) = P(σ )/(#B(m)). This convention is convenient for our working below in that
P(σ )∈ Z≥1 holds as we will see in Theorem 4.8 and (5.1).
The steady state for 1-TAZRP is trivial under the present periodic boundary condition in that
all the conﬁgurations are realized with an equal probability.
Example 2.1. We present the steady state in small sectors of 2-TAZRP and 3-TA ZRP in the
form
| ¯PL(m)⟩ =|ξL(m)⟩ + C|ξL(m)⟩ +··· + CL−1|ξL(m)⟩
respecting the symmetry HTAZRPC = CHTAZRP under the ZL cyclic shift C :|σ1, σ2, . . . , σL⟩↦→
|σL, σ1, . . . , σL−1⟩. The choice of the vector |ξL(m)⟩ is not unique. We employ multiset represen-
tation like|∅, 3, 122⟩, which would have looked as |000, 001, 120⟩ in the multiplicity representation
for 3-TAZRP.
For the 2-TAZRP one has
|ξ2(1, 1)⟩ = 2|∅, 12⟩+|1, 2⟩,
|ξ3(1, 1)⟩ = 3|∅,∅, 12⟩+ 2|∅, 1, 2⟩+|∅, 2, 1⟩,
|ξ4(1, 1)⟩ = 4|∅,∅,∅, 12⟩+ 3|∅,∅, 1, 2⟩+ 2|∅, 1,∅, 2⟩+|∅,∅, 2, 1⟩,
|ξ2(2, 1)⟩ = 2|∅, 112⟩+|1, 12⟩ +|2, 11⟩,
|ξ3(2, 1)⟩ = 3|∅,∅, 112⟩+ 2|∅, 1, 12⟩+|∅, 2, 11⟩+ 2|∅, 11, 2⟩+|∅, 12, 1⟩+|1, 1, 2⟩,
|ξ4(2, 1)⟩ = 2|∅, 1, 1, 2⟩+|∅, 1, 2, 1⟩+ 2|∅, 1,∅, 12⟩+|∅, 2, 1, 1⟩+ 2|∅, 2,∅, 11⟩+ 3|∅,∅, 1, 12⟩
+|∅,∅, 2, 11⟩+ 3|∅,∅, 11, 2⟩+|∅,∅, 12, 1⟩+ 4|∅,∅,∅, 112⟩,
|ξ2(1, 2)⟩ = 3|∅, 122⟩+|1, 22⟩ + 2|2, 12⟩,
|ξ3(1, 2)⟩ = 6|∅,∅, 122⟩+ 3|∅, 1, 22⟩+ 3|∅, 2, 12⟩+ 5|∅, 12, 2⟩+|∅, 22, 1⟩+ 2|1, 2, 2⟩,
|ξ4(1, 2)⟩ = 5|∅, 1, 2, 2⟩+ 3|∅, 1,∅, 22⟩+ 3|∅, 2, 1, 2⟩+ 2|∅, 2, 2, 1⟩+ 7|∅, 2,∅, 12⟩+ 6|∅,∅, 1, 22⟩
+ 4|∅,∅, 2, 12⟩+ 9|∅,∅, 12, 2⟩+|∅,∅, 22, 1⟩+ 10|∅,∅,∅, 122⟩,
|ξ2(3, 1)⟩ = 2|∅, 1112⟩+|1, 112⟩+|2, 111⟩+|11, 12⟩,
|ξ3(3, 1)⟩ = 3|∅,∅, 1112⟩+ 2|∅, 1, 112⟩+|∅, 2, 111⟩+ 2|∅, 11, 12⟩+|∅, 12, 11⟩
+ 2|∅, 111, 2⟩+|∅, 112, 1⟩+|1, 1, 12⟩+|1, 2, 11⟩+|1, 11, 2⟩,
|ξ2(2, 2)⟩ = 3|∅, 1122⟩+|1, 122⟩+ 2|2, 112⟩+|11, 22⟩+ 1
2|12, 12⟩,
|ξ3(2, 2)⟩ =|1, 1, 22⟩+|1, 2, 12⟩+ 2|1, 12, 2⟩+ 2|2, 2, 11⟩+ 3|∅, 1, 122⟩+ 3|∅, 2, 112⟩
+ 3|∅, 11, 22⟩+ 2|∅, 12, 12⟩+|∅, 22, 11⟩+ 5|∅, 112, 2⟩+|∅, 122, 1⟩+ 6|∅,∅, 1122⟩,
|ξ2(1, 3)⟩ =|1, 222⟩+ 3|2, 122⟩+ 2|12, 22⟩+ 4|∅, 1222⟩,
|ξ3(1, 3)⟩ = 2|1, 2, 22⟩+ 3|1, 22, 2⟩+ 5|2, 2, 12⟩+ 4|∅, 1, 222⟩+ 6|∅, 2, 122⟩+ 7|∅, 12, 22⟩
+ 3|∅, 22, 12⟩+ 9|∅, 122, 2⟩+|∅, 222, 1⟩+ 10|∅,∅, 1222⟩.
Although|ξ2(2, 2)⟩ contains 1
2|12, 12⟩, the coeﬃcients in | ¯P2(2, 2)⟩ are integers as this conﬁguration
is an order 2 ﬁxed point of C.
6 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
For the 3-TAZRP one has
|ξ2(1, 1, 1)⟩ = 2|1, 23⟩+|2, 13⟩+ 3|3, 12⟩+ 6|∅, 123⟩,
|ξ3(1, 1, 1)⟩ = 5|1, 2, 3⟩+|1, 3, 2⟩+ 9|∅, 1, 23⟩+ 3|∅, 2, 13⟩+ 6|∅, 3, 12⟩+ 12|∅, 12, 3⟩
+ 3|∅, 13, 2⟩+ 3|∅, 23, 1⟩+ 18|∅,∅, 123⟩,
|ξ4(1, 1, 1)⟩ = 17|∅, 1, 2, 3⟩+ 3|∅, 1, 3, 2⟩+ 12|∅, 1,∅, 23⟩+ 3|∅, 2, 1, 3⟩+ 7|∅, 2, 3, 1⟩+ 8|∅, 2,∅, 13⟩
+ 9|∅, 3, 1, 2⟩+|∅, 3, 2, 1⟩+ 20|∅, 3,∅, 12⟩+ 24|∅,∅, 1, 23⟩+ 6|∅,∅, 2, 13⟩+ 10|∅,∅, 3, 12⟩
+ 30|∅,∅, 12, 3⟩+ 6|∅,∅, 13, 2⟩+ 4|∅,∅, 23, 1⟩+ 40|∅,∅,∅, 123⟩,
|ξ2(2, 1, 1)⟩ = 2|1, 123⟩+|2, 113⟩+ 3|3, 112⟩+ 2|11, 23⟩+|12, 13⟩+ 6|∅, 1123⟩,
|ξ3(2, 1, 1)⟩ = 3|1, 1, 23⟩+ 2|1, 2, 13⟩+|1, 3, 12⟩+ 5|1, 12, 3⟩+|1, 13, 2⟩+ 5|2, 3, 11⟩+|2, 11, 3⟩
+ 9|∅, 1, 123⟩+ 3|∅, 2, 113⟩+ 6|∅, 3, 112⟩+ 9|∅, 11, 23⟩+ 3|∅, 12, 13⟩+ 3|∅, 13, 12⟩
+ 3|∅, 23, 11⟩+ 12|∅, 112, 3⟩+ 3|∅, 113, 2⟩+ 3|∅, 123, 1⟩+ 18|∅,∅, 1123⟩,
|ξ2(1, 2, 1)⟩ = 2|1, 223⟩+ 2|2, 123⟩+ 4|3, 122⟩+ 3|12, 23⟩+|13, 22⟩+ 8|∅, 1223⟩,
|ξ3(1, 2, 1)⟩ = 5|1, 2, 23⟩+|1, 3, 22⟩+ 7|1, 22, 3⟩+ 2|1, 23, 2⟩+ 3|2, 2, 13⟩+ 9|2, 3, 12⟩+ 3|2, 12, 3⟩
+ 12|∅, 1, 223⟩+ 8|∅, 2, 123⟩+ 10|∅, 3, 122⟩+ 17|∅, 12, 23⟩+ 4|∅, 13, 22⟩+ 3|∅, 22, 13⟩
+ 6|∅, 23, 12⟩+ 20|∅, 122, 3⟩+ 7|∅, 123, 2⟩+ 3|∅, 223, 1⟩+ 30|∅,∅, 1223⟩,
|ξ2(1, 1, 2)⟩ = 3|1, 233⟩+|2, 133⟩+ 8|3, 123⟩+ 4|12, 33⟩+ 2|13, 23⟩+ 12|∅, 1233⟩,
|ξ3(1, 1, 2)⟩ = 9|1, 2, 33⟩+ 3|1, 3, 23⟩+ 17|1, 23, 3⟩+|1, 33, 2⟩+ 7|2, 3, 13⟩+ 3|2, 13, 3⟩+ 20|3, 3, 12⟩
+ 24|∅, 1, 233⟩+ 6|∅, 2, 133⟩+ 30|∅, 3, 123⟩+ 30|∅, 12, 33⟩+ 12|∅, 13, 23⟩+ 8|∅, 23, 13⟩
+ 10|∅, 33, 12⟩+ 50|∅, 123, 3⟩+ 4|∅, 133, 2⟩+ 6|∅, 233, 1⟩+ 60|∅,∅, 1233⟩.
As these coeﬃcients indicate, steady states are highly nontrivial f or n-TAZRP with n≥ 2. The

---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-019-53-matrix-product-formula-for-steady-state-proba
section_title: "Matrix product formula for steady state probability"
section_number: 5.3
pages: 22-24
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
i,j (5.6) as
theA0-valued Boltzmann weight of a 2D vertex model. Depict it omitting the b lue arrow as
ˆRa,b
i,j = ✲✻i a
b
j
= δa+b
i+j θ(a≥ j)(a+)jkθ(a>j)(a−)b.
(5.9)
This vertex ˆRa,b
i,j made of thin arrows carrying a, b, i, j∈ Z≥0 should be distinguished from Ra,b
i,j
in (5.3) which consists of thick arrows carrying a, i∈ Bℓ and b, j∈ Bm. The factor δa+b
i+j in (5.9)
represents an ice type conservation rule. Although it is a vertex mo del whose local states range
over the inﬁnite set Z≥0, the quantities relevant to n-TAZRP become ﬁnite as we will see below.
Recall that a local state σi of n-TAZRP at site i∈ ZL has the form σi = ( σ1
i , . . . , σn
i ) in
multiplicity representation as in (2.1). With such an array σ = (σ1, . . . , σn)∈ (Z≥0)n we associate
the operator Xσ∈ End(F ⊗n(n−1)/2) deﬁned by
Xσ = Xσ1,...,σn =
∑
σ n
σ n− 1 + σ n
σ 1 + · · · + σ n ✲
✲
✲
✲
........
··· (5.10)
This is a conﬁguration sum of the A0-valued vertex model deﬁned by (5.9). Each edge ranges over
Z≥0 with the ﬁxed boundary condition on the diagonal and the free boun dary condition on the
bottom row and the rightmost column. The summand represents a tensor product of the q = 0-
oscillator operators (5.9) attached to the vertices. The diagram h as the same structure as that in
Proposition 5.2. Note however that the thick arrows there carry e lements of crystals whereas the
thin arrows here do just nonnegative integers. In short the Xσ is a corner transfer matrix of the
A0-valued vertex model 6.
Example 5.7. For n = 2 the operator Xσ with σ = (σ1, σ2) is given by
Xσ1,σ2 =
∑
j
✲
✲
σ 2
σ 1 + σ 2
j
j + σ 1 =
∑
j≥0
(a+)jkσ1
(a−)σ2
.
6 Actually the sum of elements of the corner transfer matrix in the original sense [1] since we employ the free
boundary condition on the bottom row and the rightmost colum n.
MULTISPECIES TAZRP I 23
For n = 3 the operator Xσ with σ = (σ1, σ2, σ3) is given by
Xσ1,σ2,σ3 =
∑
i,j,k
✻✻✻
σ 3
σ 2 + σ 3
σ 1 + σ 2 + σ 3
ji
k
=
∑
i,j,k
(a+)jkσ1+i−k(a−)k⊗(a+)kkσ2
(a−)σ3
⊗(a+)ikσ1
(a−)σ2+σ3
,
where the sum extends over i, j∈ Z≥0 and k∈ [0, σ1 + i]. Components of the tensor product
corresponding to the three vertices have been ordered as (bott om right)⊗(top right)⊗(bottom left).
As seen in these examples, Xσ is an inﬁnite sum in general. However the following formula,
which is our second main result in this article, is divergence-free.
Theorem 5.8 (Matrix product formula for steady state probability of n-TAZRP). The steady state
probability of the conﬁguration (σ1, . . . , σL) of n-TAZRP on the periodic chain ZL is expressed as
P(σ1, . . . , σL) = Tr
(
Xσ1··· XσL
)
,
where the trace is taken over F ⊗n(n−1)/2.
Proof. Substitute Proposition 5.5 into Theorem 5.2 and use the deﬁnitions (4 .5) and (5.10). □
Convergence of the trace is guaranteed by the equivalence to The orem 5.2 which is manifestly
ﬁnite.
Example 5.9. Consider 2-TAZRP on Z4 in the sector S(1, 1). Translating the conﬁgurations e.g.
(∅,∅, 1, 2) in multiset representation into multiplicity representation (00 , 00, 10, 01), we have
P(∅,∅,∅, 12) = P(00, 00, 00, 11) = Tr(X00X00X00X11) =
∑
Tr
(
(a+)j1+j2+j3+j4 k a−)
= 4,
P(∅,∅, 1, 2) = P(00, 00, 10, 01) = Tr(X00X00X10X01) =
∑
Tr
(
(a+)j1+j2+j3 k(a+)j4 a−)
= 3,
P(∅, 1,∅, 2) = P(00, 10, 00, 01) = Tr(X00X10X00X01) =
∑
Tr
(
(a+)j1+j2 k(a+)j3+j4 a−)
= 2,
P(∅,∅, 2, 1) = P(00, 00, 01, 10) = Tr(X00X00X01X10) =
∑
Tr
(
(a+)j1+j2+j3 a−(a+)j4 k
)
= 1,
where the operators Xσ1,σ2 are taken from Example 5.7. The sum is over j1, . . . , j4∈ Z≥0. They
agree with|ξ4(1, 1)⟩ in Example 2.1.
Example 5.10. Similarly for 3-TAZRP on Z3 in the sector S(1, 2, 1) we have
P(1, 2, 23) = P(100, 010, 011) = Tr(X100X010X011) =
∑
Tr(Y1)Tr(Y2)Tr(Y3),
Y1 = (a+)j1 k1+i1−k1 (a−)k1 (a+)j2 ki2−k2 (a−)k2 (a+)j3 ki3−k3 (a−)k3 ,
Y2 = (a+)k1 (a+)k2 k (a+)k3 k a−,
Y3 = (a+)i1 k (a+)i2 a−(a+)i3 (a−)2,
where the operators Xσ1,σ2,σ3 are again taken from Example 5.7. The sum is over ir, jr, kr (r =
1, 2, 3)∈ Z≥0 under the condition that all the powers of k in Y1 are nonnegative. There are ﬁve
such choices yielding the nonvanishing summands as


i1 j1 k1
i2 j2 k2
i3 j3 k3

 =


3 1 1
0 0 0
0 0 0

 ,


3 0 1
0 1 0
0 0 0

 ,


3 0 1
0 0 0
0 1 0

 ,


2 0 1
0 1 0
1 0 0

 ,


2 0 1
0 0 0
1 1 0

 .
Each of them contributes by 1, reproducing the result P(1, 2, 23) = 5 in agreement with |ξ3(1, 2, 1)⟩
in Example 2.1 and Example 5.3.
24 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO

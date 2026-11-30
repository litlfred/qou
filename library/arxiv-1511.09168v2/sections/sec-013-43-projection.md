---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-013-43-projection
section_title: "Projection"
section_number: 4.3
pages: 13-15
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
maps
B(m)
π1⊗···⊗πn
−→ B+(m)
ϕ−1
−→ S(m)
x ↦−→ π1(x)⊗···⊗ πn(x) ↦−→σ = (σ1, . . . , σL), (4.7)
where ϕ−1 is given by (4.6). Thus the remaining task is to construct
πa : B(m) = Bℓ1⊗···⊗ Bℓn→ Bℓa; x = x1⊗···⊗ xn↦→πa(x)
for each a∈ [1, n]. For a = 1 we set π1(x) = x1. For a∈ [2, n] we set
R1··· Ra−2Ra−1(x1⊗···⊗ xa) = πa(x)⊗ u1⊗···⊗ ua−1, (4.8)
where Rb is the combinatorial R acting on the ( b, b + 1)-th components from the left. The product
R1··· Ra−1 lets Bℓa penetrate through Bℓ1⊗···⊗ Bℓa−1 bringing it to the left end of the tensor
product. The u1⊗···⊗ ua−1∈ Bℓ1⊗··· Bℓa−1 denotes the element thereby produced, which will
not be used in the sequel. The πa(x) is depicted for a = 1, 2, 3 as
π1(x) ✛ x1 π2(x) x2
x1
u1
✛ ✻ π3(x) ✛
x1
u1
✻
x2
u2
✻ x3
(4.9)
The diagram for π3(x) is a concatenation of (4.3) rotated by 90 degrees. Note that πa(x) actually
depends only on the left a components of x = x1⊗···⊗ xn. We postpone the proof of the fact
π1(x)⊗···⊗ πn(x)∈ B+(m) to Lemma 4.4.
Example 4.3. Consider x = 114⊗ 202⊗ 210⊗ 001 in Example 3.2. Then π1(x) = 114 and the
other πa(x)’s are determined from the diagrams
112 202
114
204
✛ ✻ 111 102
114
105
✛ ✻ 210
202
310
✛ ✻ 001 100
114
213
✛ ✻ 010
202
112
✛ ✻ 001
210
201
✛ ✻
as π2(x) = 112, π3(x) = 111 and π4(x) = 001. They indeed satisfy π1(x)≥ π2(x)≥ π3(x)≥
π4(x), assuring π1(x)⊗ π2(x)⊗ π3(x)⊗ π4(x)∈ B+(m). Applying the bijection ϕ−1 (4.6) further
we obtain the 4-TAZRP state π(x) = (3 , 3, 1124) in multiset representation and (0010 , 0010, 2101)
in multiplicity representation.
14 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
One can construct a single diagram that depicts π1(x), . . . , πn(x) simultaneously. We illustrate
the procedure for n = 3.
✻ ✻
✲
✲
✛
x1 x2 x3
π3(x)
= ✲
✲
✲
x1 x2 x3
π3(x)
π2(x)
π1(x)
First we attach an extra vertex on top of the deﬁning diagram of π3(x). This enables us to apply
the Yang-Baxter equation to move the arrow going from x3 to π3(x) around to get the right
diagram, where the newly generated states on the diagonal bound ary edges are identiﬁed with
π1(x) and π2(x) by (4.9). A similar procedure for n = 4 goes as
✲
✲
✲
✻ ✻ ✻✛
x1 x2 x3 x4
π4(x)
=
✲
✲
✲
✲
x1 x2 x3 x4
π4(x)
π3(x)
π2(x)
π1(x)
Here we have used the diagram representation of π3(x) derived for n = 3. For n general it look as
✲
✲
✲
x1 x2··· xn
πn(x)
.....
π2(x)
π1(x)
.....
(4.10)
We have bent the arrows so that there are n incoming ones from the bottom and n outgoing ones to
the right. This turns out to be a natural shape when the diagram is e mbedded into a layer-to-layer
transfer matrix of 3D lattice model associated with the tetrahedr on equation [18, 19]. Now we are
ready to show that π1(x)⊗···⊗ πn(x)∈ B+(m) indeed holds in (4.7).
Lemma 4.4. πa(x) deﬁned by (4.8) satisﬁes π1(x)≥···≥ πn(x).
Proof. The diagram (4.10) tells that Rℓa,ℓa+1(πa(x)⊗ u) = πa+1(x)⊗ v holds for some u∈ Bℓa+1
and v∈ Bℓa . Then the assertion follows from (4.2). □
The diagram (4.10) reminds us of a corner transfer matrix [1, Chap.1 3]. In fact, in the forth-
coming Theorem 5.2 it will be used exactly as the matrix element of it for the Uq( ˆslL)-vertex model
associated with the symmetric tensor representations of degree s ℓ1, ℓ2, . . . , ℓn at q = 0, where every
vertex is frozen to the combinatorial R and all the edge variables are uniquely determined from
the input x1, x2, . . . ,xn.
MULTISPECIES TAZRP I 15
Example 4.5. Take again x = 114⊗ 202⊗ 210⊗ 001 in Example 3.2. Then π1(x), . . . , π4(x) are
calculated as
π4(x) = 001 ✲ 001
210π3(x) = 111 ✲
100
✻
103 ✲ 013π2(x) = 112 ✲
102
✻
010
✻
204 ✲ 312 303 ✲π1(x) = 114
114
✻
✲
202
✻
210
✻
001
✻
They agree with those obtained in Example 4.3.

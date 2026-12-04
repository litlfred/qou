---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-016-a-sl2c-relating-the-cartan-and-iwasawa-decomposi
section_title: "A SL(2,C): relating the Cartan and Iwasawa decomposition"
section_number: null
pages: 21-23
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
We quickly establish the formulas relating the Cartan and Iwasawa decomposition of SL(2, C) matrices.
So let Λ be in SL(2, C). There is a unique couple ( B,H ) in SH2(C)×SU (2) such as:
Λ =BH (A1)
This is the Cartan decomposition.
Now, there is also a unique couple ( L,H ) in SB(2, C)×SU (2) such as:
Λ =LH (A2)
This is the Iwasawa decomposition if we choose L with the following restriction: the diagonal must be real and
positive.
Now can we relate this two decomposition. Let Λ be an SL(2, C) matrix and ( B,L,H B,HL) be in SH2(C)×
SB(2, C)×SU (2)×SU (2) with:
Λ =BHH =LHL (A3)
First, let’s decompose L into the Cartan decomposition:
L =BH (A4)
We look for solution of the form:
H =α
(
L + (L−1)†)
(A5)
We consider the constraint HH† = 1:
αα∗(
L + (L−1)†)(
L† +L−1)
= 1
⇔αα∗(
LL† + 1 + 1 + (L−1)†L−1)
= 1
We have: (L−1)†L−1 +LL†∝ 1 because LL† is hermitian. So:
(
2 + Tr
(
L†L
))
|α|2 = 1 (A6)
ForL with positive diagonal, H has a real determinant if and only if α is real. We can similarly show that α must be
positive in order for the determinant to be positive. Those conditions are requiredd as H has determinant 1. So:
H = L + (L−1)†
√
2 + TrLL† (A7)
Now we can write the B that goes with it:
B = 1 +LL†
√
2 + TrLL† (A8)
which is clearly hermitian. If BH =L then we found the decomposition that we already know to be unique. We ﬁnd:
BH = 2L + (L−1)†LL†L
2 + TrLL† (A9)
By explicitly writing L as:
L =
(
λ 0
z λ−1
)
(A10)
we ﬁnd:
(L−1)† +LL†L = Tr(LL†)L (A11)
And so:
BH =L (A12)
Now, getting back to our initial decomposition, we have:
Λ =LHL =BHHL (A13)
By uniqueness of the decompositions, we can therefore relate the two decompositions:
B = 1 +LL†
√
2 + TrLL† (A14)
HB = L + (L−1)†
√
2 + TrLL†HL (A15)

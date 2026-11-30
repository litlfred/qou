---
doc_id: arxiv-0809.5123v1
doc_title: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES"
section_id: sec-008-54-the-growth-series-of-cn-reprise
section_title: "The growth series of Cn: reprise"
section_number: 5.4
pages: 16-17
source_pdf: arxiv-0809.5123v1.pdf
source_sha256: 4a54220a85288493
toc_source: outline
doc_brief: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES — The convex hull of the roots of a classical root lattice is called a root polytope."
---
theoretic derivation of the growth series of Cn. For this, notice from the description in
Section 4 that the lattice points in PCn are the vertices of PDn, together with the vertices
of 2♦n. We can therefore build a unimodular triangulation of the boundary ofPCn by starting
from our unimodular triangulation of PDn. However, instead of triangulating the 2 n cross-
polytope facets, we cone over each such facet F from the corresponding vertex vF of 2♦n. By
projecting vF into the barycenter of F , we see that counting the number of up to ( n− 1)-
dimensional faces added by each coning operation amounts to counting the total number of
interior faces in the triangulation of ♦n−1 obtained by coning over the origin. These numbers,
in turn, are encoded in the generating function
fint({0}⋆∂♦n−1)(x) = x
(
f∂♦n−1(x)− 1
x
)
+ 1 = (1 + 2 x)n−1.
As before, the faces corresponding to the cones over diﬀerent cross-polytope facets are disjoint,
so that their total number is counted by the generating function
FCn,total ♦n−1(z,x ) = 2 z ∂
∂z
∑
n≥2
(1 + 2x)n−1zn = −2(2x + 1)z2(2xz +z− 2)
(2xz +z− 1)2 .
Combining generating functions as before, we obtain
(x− 1)HC(z,x ) = FCn,total ♦n−1
(
z(x− 1), 1
x− 1
)
+FDn,total ∆n,2
(
z(x− 1), 1
x− 1
)
+ (x− 1)
∑
n≥2
(z(x− 1))n.
ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES 17
HC(z,x ) = z2 1 + 6x +x2− (x− 1)2(x + 1)z
1− 2(x + 1)z + (x− 1)2z2
=
(
1 + 6x +x2)
z2
+
(
1 + 15x + 15x2 +x3)
z3
+
(
1 + 28x + 70x2 + 28x3 +x4)
z4
+
(
1 + 45x + 210x2 + 210x3 + 45x4 +x5)
z5 +O(z6).
Again, it is easily checked that HC(z,x ) =∑
n≥2pn(x)zn with
pn(x) =
n∑
k=0
(2n
2k
)
xk.

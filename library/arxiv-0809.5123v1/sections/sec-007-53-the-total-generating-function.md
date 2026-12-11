---
doc_id: arxiv-0809.5123v1
doc_title: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES"
section_id: sec-007-53-the-total-generating-function
section_title: "The total generating function"
section_number: 5.3
pages: 15-16
source_pdf: arxiv-0809.5123v1.pdf
source_sha256: 4a54220a85288493
toc_source: outline
doc_brief: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES — The convex hull of the roots of a classical root lattice is called a root polytope."
---
functions:
Ftriang∂PDn(z,x ) = FDn,total int♦n−1(z,x ) +FDn,total ∆2,n(z,x ) + 1
x
∑
n≥2
zn,
where the last term corresponds to a count for the empty face in each dimension. We could
now extract the f-vector via a routine calculation; however, it will be easier to do this with
the h-vector in hand.
For this, we form a unimodular triangulation ∆ of the interior of PDn by coning over
triang∂PDn from the origin. However, since we are interested only in the h-vector of the
resulting triangulation, we can use two well-known properties of h-polynomials to simplify
things. Namely, the h-polynomialh∆1⋆∆2(x) =h∆1⋆∆2 of the join of two simplicial complexes
equals the product h∆1h∆2 of the individual h-polynomials; moreover, the h-polynomial of a
point is h{0} = 1. Thus,
h∆ = h(triang∂PDn)⋆{0} = htriang∂PDn,
and it suﬃces to calculate the h-polynomial corresponding to triang ∂PDn. For this, we need
to re-index each polynomial
[zn]Ftriang∂PDn(z,x ) =
n∑
i=0
fi−1xi−1
to read instead ∑n
i=0fi−1xn−i; we achieve this by setting
~Ftriang∂PDn(z,x ) = 1
xFtriang∂PDn
(
zx, 1
x
)
.
16 FEDERICO ARDILA, MATTHIAS BECK, SERKAN HOS ¸TEN, JULIAN PFEIFLE, AND KIM SEASHORE
Since h∆(x) =f∆(x− 1), we obtain the generating function for the h-polynomials as
HD(z,x ) = ~Ftriang∂PDn(z,x− 1)
= z2 (1 +x)2− 3(1 +x)(1 +x2)z + (3 +x2)(1 + 3x2)z2− (x− 1)2(1 +x)(1 +x2)z3
(xz +z− 1)2(1− 2z(1 +x) +z2(x− 1)2)
= z2
2
(
1
1
(√x−1)4− z
(√x−1)2
+ 1
1
(√x+1)4− z
(√x+1)2
)
+ 2xz2(xz +z− 2)
(xz +z− 1)2
=
(
1 + 2x +x2)
z2
+
(
1 + 9x + 9x2 +x3)
z3
+
(
1 + 20x + 54x2 + 20x3 +x4)
z4
+
(
1 + 35x + 180x2 + 180x3 + 35x4 +x5)
z5 +O(z6).
It is now straightforward to check that HD(z,x ) =∑
n≥2pn(x)zn is the generating function
for Colin Mallows’s formula conjectured in Conway and Sloane [6]:
pn(x) = (1 +√x)2n + (1−√x)2n
2 − 2nx(1 +x)n−2,
and from this we extract the f-vector stated in Theorem 1 without too much diﬃculty.

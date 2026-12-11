---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-022-103-volume-and-mean-curvature-of-p
section_title: "Volume and mean curvature of P ("
section_number: 10.3
pages: 24-24
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
Proposition 10.2 (Milnor [14]) The volume of a hyperbolic simplex in the upper
half space model with vertices at ∞, (0, 0, 1), (1, 0, 0) and (cos θ, sin θ, 0) is L((π − θ)/2),
where L is the Lobachevsky function (1).
Let G be a bipartite planar graph with an isoradial embedding, and P (G∗) the
hyperbolic polyhedron associated to its dual (vertices of P are vertices of G∗). For
each rhombus R(wb) of G let w, x, b, y be its four vertices; we can decompose P into
simplices, so that the part of P over R consists of two simplices with vertices w, x, y, ∞
and b, x, y, ∞. Here vertices x, y are ideal whereas w and b are in the interior of
hyperbolic three-space (at Euclidean distance 1 from the xy-plane). Each of these
simplices has volume L(θ), where θ is the half-angle of the rhombus. Therefore in the
expression for the determinant of ¯∂, the sum of the terms involving L is 1
2π times the
volume of P .
The mean curvature of a compact convex polyhedron in H3 is by deﬁnition the sum
over the edges of ( π − θdih)ℓ, where θdih is the dihedral angle and ℓ is the hyperbolic
edge length. For an ideal polyhedron, the edge lengths are in ﬁnite, so one ﬁrst assigns
a small horosphere to each vertex and then computes the edge l engths in the exterior of
these horospheres. This deﬁnition of course depends on the r adii of the horospheres. In
the case of a P arising from an isoradial embedding of G we can choose for a ﬁxed small
ǫ all the horospheres to be Euclidean balls of diameter ǫ; in this case the hyperbolic
length of an edge between points v1 and v2 is exactly
2 log |v2 − v1|
ǫ ,
where |v2 − v1| is the Euclidean distance from v1 to v2.
For a rhombus of half-angle θ, the dihedral angle of P at the dual edge is π − 2θ.
Therefore the mean curvature per vertex of P is
4
|G1|
∑
e∈G1
θ log 2 sin θ
ǫ = −4π log ǫ + 4
|G1|
∑
e∈G1
θ log 2 sin θ (16)
this last equality holds since at each vertex the sum of the ha lf-angles is π. Finally it
makes sense to deﬁne the normalized mean curvature to be the above formula (16)
without the −4π log ǫ term.

---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-002-a-closure-constraints
section_title: "A Closure constraints"
section_number: null
pages: 3-4
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
Let us review the closure constraints in ﬂat case. Indeed we know from Minkowski’s theorem (e.g. [20]) that there
is a unique way (up to a translation) of reconstructing a polyhedron from the normals to its faces. The situation is
even simpler in the case of a tetrahedron, in which case its reconstruction from the normals is rather straightforward.
So let us study the standard ﬂat tetrahedron (ﬁg.2) in R3 before generalizing to the hyperbolic case in the next
sections. We deﬁne a ﬂat tetrahedron by its four vertices ( a,b,c,d ) with the triangle and their normals labeled by
a
b
c
d
Nc
FIG. 2: A ﬂat tetrahedron, with normals are labeled by the opposite vertex.
their respective opposite vertex. The game is to ﬁnd a relation satisﬁed by these normals and such that once assumed,
it is always possible to reconstruct a unique corresponding tetrahedron.
Using the normals, we only study the tetrahedron up to a global translation. As a consequence, all the information
needed to characterize the tetrahedron is in the vectors − →ab,− →ac,− →ad, deﬁning the relative position of its four vertices.
Let us assume that the tetrahedron is not degenerate, i.e the four points do not lay in the same plane. We further
assume that the vectors (− →ab,− →ac,− →ad) are oriented such that (− →ab×− →ac)·− →ad> 0, else we would simply switch the points
b and c.
We deﬁne the outward vectors normal to the faces with their norm given by the face area:
− →Nb = 1
2
− →ad×− →ac, (5)
− →Nc = 1
2
− →ab×− →ad, (6)
− →Nd = 1
2
− →ac×− →ab, (7)
and:
− →Na = 1
2
− →bc×− →bd = 1
2
(− →ad×− →ab +− →ab×− →ac−− →ad×− →ac
)
. (8)
These normals obviously satisfy the symmetric relation:
− →Na +− →Nb +− →Nc +− →Nd = 0 (9)
This is the closure constraints for the ﬂat tetrahedron.

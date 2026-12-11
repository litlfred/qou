---
doc_id: arxiv-0809.5123v1
doc_title: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES"
section_id: sec-005-51-triangulating-the-cross-polytope-facets
section_title: "Triangulating the cross-polytope facets"
section_number: 5.1
pages: 12-13
source_pdf: arxiv-0809.5123v1.pdf
source_sha256: 4a54220a85288493
toc_source: outline
doc_brief: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES — The convex hull of the roots of a classical root lattice is called a root polytope."
---
cross-polytopes are simplicial, the way in which we choose to triangulate them will not aﬀect
the triangulations of the hypersimplex facets, and the entire boundary of the cross-polytope
will be contained in the triangulation. More precisely, there are
( m
k+1
)
2k+1 faces of dimen-
sion k in the boundary complex of an m-dimensional cross-polytope; we include the empty
face by allowing k =−1. These numbers assemble into the generating function
f∂♦m(x) =
m−1∑
k=−1
( m
k + 1
)
2k+1xk = 1
x
m∑
k=0
(m
k
)
(2x)k = (1 + 2x)m
x .
We now extend the boundary to a unimodular triangulation of ♦n−1. However, just as in
Section 4, we must be careful to only use lattice points from our root lattice ; for Dn this
means that we must exclude the centroid of each ♦n−1 from the triangulation, because it has
odd coordinate sum.
Instead, setting m = n− 1, we need to triangulate the interior of ♦m without using any
new vertices. There is still not much choice in the matter, since all such triangulations are
combinatorially isomorphic; they are determined by the choice of a diagonal connecting two
opposite vertices, say v2m−1 and v2m. The faces of the triangulation of ♦m are then either
faces of the boundary ∂♦m, or joins {v2m−1,v 2m}⋆F , where F is a face of the “equatorial”
∂♦m−1. Here we include the caseF =∅, which we take to yield the diagonal conv{v2m−1,v 2m}
itself. However, we exclude the faces in the boundary ∂♦m from our count, because these will
ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES 13
be included in the generating function of the triangulation of the hypersimplex facets. Thus,
the f-vector of interior faces of our triangulation of ♦n−1 is
fint ♦n−1(x) = x2f∂♦n−2(x) = (1 + 2 x)n−2,
and these values assemble into the following generating function for the number of interior
faces of ♦n−1:
Fint ♦n−1(z,x ) =
∑
n≥2
fint ♦n−1(x)zn =
∑
n≥2
x(1 + 2x)n−2zn = − xz2
2xz +z− 1.
BecausePDn has 2n cross-polytope facets, we obtain the total count of such interior faces as
FDn,total int♦n−1(z,x ) = 2 z ∂
∂zFint ♦n−1(z,x ) = −2xz2(2xz +z− 2)
(2xz +z− 1)2 .
For thef-vector, this means
f total int♦n−1
k = n 2k
(n− 2
k− 1
)
.
Note that there is no double-counting here, because the interior faces of the triangulations of
the cross-polytope facets are disjoint.

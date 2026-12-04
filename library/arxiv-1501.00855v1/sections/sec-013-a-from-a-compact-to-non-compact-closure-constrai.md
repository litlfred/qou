---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-013-a-from-a-compact-to-non-compact-closure-constrai
section_title: "A From a compact to non-compact closure constraint"
section_number: null
pages: 17-18
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
As for now, we have identiﬁed a closure relation for the hyperbolic tetrahedron in terms of normals, associated each
of its triangular face, living in the compact group SU(2). The geometrical interpretation of this closure relation is
clear but it is algebraically very diﬀerently from the Gauss law proposed in [17], living on graph’s vertices generating
the SU(2) gauge invariance, which should be related to a closure constraint for hyperbolic polyhedra in the expected
curved twisted geometry interpretation of the deformed phase space for loop quantum gravity. Indeed, the Gauss law
reads as a product of non-compact SB(2, C) group elements,LALBLCLD = I for instance in our 4-valent case dual to a
tetrahedron. These triangular matrices are understood as the hyperbolic counterpart of 3-vectors in the ﬂat case, and
thus are natural candidates to be understood as normal vectors to the triangular faces of the hyperbolic tetrahedron.
However, up to now, we have develop a well-deﬁned notion of “normal rotations” in SU(2) to the hyperbolic triangles,
which seems natural taking into account that their area is given by the deﬁcit angle and is thus bounded by π (times
the curvature scale κ2), and therefore naturally represented by a compact group element. The goal of this section is
to ﬁnd a common ground to these two points of view and identify a closure relation for the hyperbolic tetrahedron
in terms of SB(2, C) group elements and which would be a fortiori equivalent to the compact closure relation that we
have already introduced and discussed in the previous section.
A ﬁrst attempt towards this reconciliation is to try to directly convert theH-closure relation into triangular matrices.
Indeed, considering the SU(2) holonomy H around a hyperbolic triangle, it is constructed as a product H =h1h2h3
of SU(2) group elements h1,2,3 coming from the Cartan decomposition of the translation vectors 𝓁1,2,3 along the three
triangle edges. It is possible to write the SU(2) group elements explicitly in terms of the original SB(2 , C) elements:
hi = 𝓁i + (𝓁†
i)−1
√
2 + Tr(𝓁i𝓁†
i)
. (60)
This allows to write the SU(2) normal rotation to the triangle directly in terms of the 𝓁i’s:
H = 1√(
2 + Tr𝓁1𝓁†
1
)(
2 + Tr𝓁2𝓁†
2
)(
2 + Tr𝓁3𝓁†
3
)
[(
2 + Tr𝓁1𝓁†
1 + Tr𝓁3𝓁†
3
)
+ (𝓁1𝓁†
1)(𝓁−1
3 (𝓁−1
3 )†)−1 + (𝓁1𝓁†
1)−1(𝓁−1
3 (𝓁−1
3 )†)
]
(61)
which was simpliﬁed using the triangle closure relation𝓁1𝓁2𝓁3 = 1. Since we can express the normal rotations in terms
of the SB(2, C) group elements, we can translate the whole compact closure relation for the tetrahedron in terms of
triangular matrices. However, without some magic trick or simpliﬁcation, the resulting relation does not look like a
simple equation LALBLCLD = I in terms of SB(2, C) normal vectors to the triangles.
It might be more enlightening to look at these closure relations from a geometrical point of view. Our hyperbolic
tetrahedron is deﬁned by 4 points on the 3-hyperboloidH3. This also deﬁnes a ﬂat tetrahedron in the four-dimensional
R3,1. The hyperbolic tetrahedron has bounded hyperbolic triangle areas while the ﬂat tetrahedron has naturally un-
bounded ﬂat triangle areas. Let us look at the ﬂat tetrahedron, each face i has a normal bi-vectorBµν
i (antisymmetric
in µ↔ν) satisfying the bi-vector closure constraints:
∑
i
Bµν
i = 0. (62)
To turn it into a 3-vector closure constraint, of the type ∑
i ⃗Ni = 0 with ⃗Ni∈ R3, we can identify the (time-like)
vectorT normal to the hyperplane containing the ﬂat tetrahedron. But then to reconstruct the tetrahedron in R3,1,
we would require both the 3-vector closure constraint and the time-like normal 4-vectorT . Another way to proceed is
to focus on the spatial part of the bivectors Bab
i , that is their projection on the canonical R3 hyperplane. A 3-bivector
carries the same data as a 3-vector and we are left with a spatial closure constraint∑
iBc
i = 0, which deﬁnes a unique
tetrahedron in R3. Now to recover the original tetrahedron in the four-dimensional space-time R3,1, we simply have
to lift each point from R3 to the hyperboloid H3 by assigning them the appropriate (unique) time coordinate.This
way, both the ﬂat tetrahedron or hyperbolic tetrahedron are entirely determined by their (same) spatial projection,
which deﬁnes a tetrahedron in R3.
However, this way of describing a hyperbolic tetrahedron by its 3d shadow deﬁned by a classical ﬂat 3-vector closure
constraint is not the way we proceed here, although it might be an interesting point of view to bridge between the
geometrical interpretation of regular twisted geometries and the want-to-be hyperbolic twisted geometries encoded by
the deformed loop gravity phase space introduced in [17]. Here, it seems that the appropriate perspective is that we do
not consider the one hyperplane containing the whole ﬂat tetrahedron, but the individual hyperplanes each containing
one hyperbolic triangular face of the hyperbolic tetrahedron. Then we would be considering the 3d normal vector to
each face but these diﬀerent hyperplanes, which must be related to each other by a suitable Lorentz transformations.
This would deﬁnitely lead to a deformed closure constraint for the hyperbolic tetrahedron, with some non-abelian
structure (due to the non-trivial parallel transport between the reference frames of each hyperbolic triangle).
Although we keep this as intuition, we will not proceed along this path here. We choose a simpler method, directly
deﬁning SB(2, C) normals to each hyperbolic triangle, such that they obviously satisfy a simple closure relation.
Working at a completely algebraic level allows us to further show that our closure constraints reversely uniquely
deﬁnes the hyperbolic tetrahedron (up to a global translation).
H3
1
b
a
FIG. 9: Schematic view of the possible projections in 3D. In blue, we have the projection onto the hyperplane containing the
ﬂat tetrahedron, in green, the projection onto the tangent hyperplane to the identity.

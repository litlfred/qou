---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-015-conclusion-outlook
section_title: "Conclusion & Outlook"
section_number: null
pages: 20-21
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
In this paper, we investigated the question of closure constraints for the hyperbolic tetrahedron in the context of loop
quantum gravity with a non-vanishing cosmological constant. Our goal was to do this ﬁrst step towards interpreting
the deformed phase space structure for loop gravity on a given graph deﬁned in [17], by lifting the standard T∗SU(2)
structure to SL(2, C) provided with its classical r-matrix, as discrete 3d hyperbolic geometries to be embedded in a
3 + 1-dimensional space-time.
The setting of our analysis is rather simple: we consider the hyperbolic tetrahedron formed by four points (a,b,c,d )
on the 3-hyperboloid of ﬁxed norm time-like vectors in R3,1 with its four faces as hyperbolic triangles, and we look
for a closure constraint between “normals” associated to its triangular faces that carry the information about their
area and direction (for instance the 2-hyperboloid section or 3d hyperplane in which the triangle lives). For a ﬂat
tetrahedron in R3, the normal vectors to the triangle are 3-vectors, constrained to sum to 0. When providing the
set of ﬂat tetrahedra with an appropriate Poisson structure, this simple closure constraint is further understood to
generate global 3d rotations. The task was to generalize this to the hyperbolic tetrahedron.
The simplest closure constraint for the hyperbolic tetrahedron turned out actually to consider the standard ﬂat
closure constraint for the ﬂat tetrahedron made of the four projections of the hyperbolic tetrahedron’s vertices onto
the canonical hyperplane R3. This somewhat artiﬁcial method does not allow for an intrinsic understanding of the
discrete hyperbolic geometry. Following the structures of the deformed phase space proposed in in [17], we have been
led to two more interesting proposals:
• A compact closure constraint, in terms of SU(2) group elements interpreted as the normal rotations to the
hyperbolic triangles:
HabcHacdHadb~Hbdc = I, ~Hbdc = (habHbdch−1
ab ) = (habHbcdh−1
ab )−1,
where the H’s are SU(2) holonomies around the triangular faces, deﬁning the “normal rotations” to these
hyperbolic triangles such that their rotation angle gives the triangle’s area and their rotation axis is the normal
to the plane tangent to the triangle at its chosen root point. The ﬁrst three holonomies correspond to the three
triangles sharing the root point a of the tetrahedron, while the fourth holonomy needs to be corrected by a
conjugation by a group element hab representing the parallel transport along the edge ab. There is another
constraint on the normal rotations, TrH≥ 0, which correspond to the fact that the sum of the angles around a
hyperbolic triangle is bounded by π. It could further require an additional constraint, potentially on the Gram
matrix of the holonomies H, to ensure the existence of the hyperbolic tetrahedron.
• A non-compact closure constraint, in terms of SB(2, C) group elements interpreted as the normal vectors to the
hyperbolic triangles:
LabcLbcdLcdaLdab = I,
where theL’s are SB(2, C) elements similar to the wedge product of edge translation vectors for each hyperbolic
triangle, mimicking the construction for the ﬂat triangles and tetrahedron. This closure constraint depends on
the choice of a (cyclic) order between the four vertices of the tetrahedron, which determines the order of the
triangles appearing in the constraint and deﬁnition of each L for each triangle.
Both closure constraints uniquely determines the hyperbolic tetrahedron up to global translations on the 3-
hyperboloid. Their oﬀer their own perspective and have their own diﬀerent advantages. On the one hand, the
compact closure constraint has a neat geometrical interpretation and seems to have one sector corresponding to the
hyperbolic tetrahedron and triangles, while another sector (with TrH≤ 0) would correspond to spherical tetrahedron
and triangles, thus allowing for the possibility of switch of signs for the cosmological constant or more generally for a
local average mean curvature. A similar point of view has been put forward and explored in the recent work [22]. On
the other hand, the non-compact closure constraint has a incredibly simple algebraic structure and corresponds to
the same Gauss law generating the SU(2) gauge invariance (equivalently 3d global rotations of the tetrahedron and
triangles) in the deformed phase space for loop quantum gravity as proposed in [17].
The present analysis could be further clariﬁed by some mathematical improvements, such as a proof (or dis-proof)
that there is indeed no further implicit constraint between the normal rotations to the hyperbolic triangles, or a clear
geometrical interpretation for the SB(2 , C) normal vectors to the hyperbolic triangles, and ﬁnally a direct proof of
the equivalence between the compact and non-compact closure constraints. Beyond these technical issues, this work
opens the door to deeper questions about the algebra and geometry of the q-deformed phase space for loop quantum
gravity and the interpretation of the deformation as accounting for a non-vanishing cosmological constant:
• In the deformed phase space on a given graph Γ, one deﬁnes two types of constraints: a Gauss law at the graph’s
nodes, as a product of SB(2, C) group elements, which generates a gauge invariance under SU(2) transformations,
and a deformed ﬂatness constraints around the graph’s loops, as a product of SU(2) group elements, which
generates translations of the corresponding elements. Following the standard interpretation of the loop gravity
phase space as twisted geometries, it is therefore tempting and natural to seek to interpret the Gauss law at
a closure constraints for discrete blocks of hyperbolic geometry, in particular for hyperbolic tetrahedron dual
to 4-valent nodes.This is the perspective taken in the present work. One should nevertheless wonder if the
geometrical interpretation of the Gauss law and ﬂatness constraint is as straightforward as proposed in [17] and
whether one can not be mapped onto the other, or at least reformulated in similar terms.
• Following this line of thought, we would like to recast the set of hyperbolic tetrahedra as a phase space, as in
the ﬂat case, and analyze the ﬂow generated by the closure constraints introduced here. We expect the non-
compact closure constraints to generate 3d rotations, while we do not expect the compact closure constraints
to be ﬁrst class. Failure of this expectation might indicate a wrong intuition in the geometrical interpretation
of the deformed phase space as hyperbolic twisted geometries. One should also keep in mind that, although it
is convenient to interpret the loop gravity phase space on a ﬁxed graph, and therefore its spin network states at
the quantum level, as discrete classical geometries (twisted geometries, generalizing Regge triangulations), this
is not necessarily an imperative of the theory.
• Since the compact closure constraint seems to oﬀer two sectors, one corresponding to hyperbolic tetrahedra,
while the other is speculated to correspond to spherical tetrahedron, it would be interesting to investigate this
direction further and understand if it is possible to deﬁne a phase space containing both spherical and hyperbolic
tetrahedra, on which the compact closure constraint would generate well-deﬁned gauge transformations. We
believe that [22] oﬀers a good starting point towards such a goal.
• We would need to investigate whether all our framework is generalizable beyond the tetrahedron to hyperbolic
polyhedra with arbitrary number of faces, and how it would ﬁt with the deformed loop gravity phase space
structure and its geometrical interpretation.
We believe that these points would constitute a substantial progress towards understanding the q-deformation of
loop quantum gravity as accounting for a cosmological constant in 3 + 1-dimensions, thus generalizing the previous
work [17] dealing with discrete hyperbolic geometries in 2 + 1-dimensions.

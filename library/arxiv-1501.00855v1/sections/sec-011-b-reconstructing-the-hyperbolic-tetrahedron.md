---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-011-b-reconstructing-the-hyperbolic-tetrahedron
section_title: "B Reconstructing the Hyperbolic Tetrahedron"
section_number: null
pages: 15-17
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
We want this closure condition on the normal rotations to uniquely deﬁne (up to a translation) a tetrahedron. Or
in other words, we need to be able to reconstruct the original tetrahedron from the four normal rotations satisfying
the closure relation.
Let us start with four SU(2) group elements HA,B,C,D satisfying the closure relation:
HCHBHDHA = I.
We would like to identify these four group elements to the four normal rotations to the triangles of a hyperbolic
tetrahedron. We ﬁrst insist on two important remarks:
• We break the apparent symmetry between these four group elements and we single out the last group elementHA.
We will identify the ﬁrst three group elements HB,C,D to the normal rotations of to the three triangles sharing
the root point of the tetrahedron. The last group element HA will be identiﬁed a posteriori as the holonomy
around the last triangle (opposite to the root) properly pulled back to the root point. Our reconstruction
procedure is thus not invariant under circular permutations of the four normal rotations. It might be interesting
to study the eﬀect of permutations (and the associated braiding) on the reconstructed tetrahedron, but it does
not seem important for our present purpose and we postpone it for possible future investigation.
• The four group elementsHA,B,C,D can not be arbitrary SU(2) elements. They are restricted to live in the SO(3)
hemisphere connected to the identity, or in simpler terms Tr H≥ 0. This ensures that their rotation angles θ
remains in [0,π ]. We speculate that the other part of SU(2) will be relevant to spherical triangles and tetrahedra
(embebbed inS3).
We now proceed similarly to the last case. We ﬁrst ﬁx the root a, or apex, of our tetrahedron to the hyperboloid
origin for simplicity’s sake. From the three normal rotations to the triangles attached to a, we can deduce the boost
directions ˆu1, ˆu2 and ˆu3 of the three edges leaving a towards the points b,c,d . They are the tangent vectors of these
edges. We simply have to determine the lengths of those edges to conclude the reconstruction. In the ﬂat case, we
used the tetrahedron volume as a global scale factor to compute the edge lengths. Here we will proceed slightly
diﬀerently and use the deﬁcit angles associated to the three triangles, θ1, θ2 and θ3, (see ﬁg.8), to deduce the edge
lengths, η1, η2 and η3.
a
b
c
d
u
u
u1
2
3
θ
1
θ
2
θ
3
η
η
η1
2
3
FIG. 8: Notations for the reconstruction of the hyperbolic tetrahedron
For the triangle (abc), the holonomy angle θ3 and the normal rotation axis ˆv3 are related to the boost parameters
and directions through eqn.(47):
(
1
1
tanh η1
2 tanh η2
2
− ˆu1· ˆu2
)
ˆu1× ˆu2 = tanθ3
2 ˆv3,
Since all the factors are positive by deﬁnition or construction, one can get the direction ˆu1 by taking the cross-product
ˆv3× ˆv2:
(ˆv3× ˆv2)∝ (ˆu1· ˆu2)× (ˆu3· ˆu1)∝ [ˆu1· (ˆu3· ˆu2)] ˆu1,
keeping in mind that we have chosen the convention ˆu1· (ˆu3· ˆu2)< 0. to ensure that we are looking at the outward
triangle normals. Now that we have reconstructed the direction ˆ u1,2,3 from the normal rotations, we are left with
computing the edge lengths η1,2,3.
Let us call θ12∈ [0,π ] the angle between the boost directions ˆu1 and ˆu2, with the convention sinθ12≥ 0. Then we
can express the product of the hyperbolic tangents of η1 and η2 in terms of θ3 and θ12. Proceeding similarly for the
two other triangles gives us the following identities:
tanhη1
2 tanhη2
2 = tan θ3
2
sinθ12 + tanθ3
2 cosθ12
(54)
tanhη1
2 tanhη3
2 = tan θ2
2
sinθ13 + tanθ2
2 cosθ13
(55)
tanhη2
2 tanhη3
2 = tan θ1
2
sinθ23 + tanθ1
2 cosθ23
(56)
Taking the appropriate products and ratios, we get:
tanh2 η1
2 = sin(θ23− θ1
2 )
sin θ1
2
× sin θ2
2
sin(θ13− θ2
2 )× sin θ3
2
sin(θ12− θ3
2 ) (57)
tanh2 η2
2 = sin(θ13− θ2
2 )
sin θ2
2
× sin θ1
2
sin(θ23− θ1
2 )× sin θ3
2
sin(θ12− θ3
2 ) (58)
tanh2 η3
2 = sin(θ12− θ3
2 )
sin θ3
2
× sin θ2
2
sin(θ13− θ2
2 )× sin θ1
2
sin(θ23− θ1
2 ) (59)
Thus positive solutions are unique if they exist. So we proved the unicity of the solution. We are however left with
a priori non-trivial constraints between the initial normal rotations in SU(2). At this stage, we do not have a clear
geometrical understanding of these constraints, although they are clearly related to triangular inequalities between
the angles within each triangle. When one of these signs is negative, it is equivalent of an obtuse angle in one of the
triangle, which should be compensated by at least another angle becoming obtuse too. We could conjecture that these
sign constraints simply amount to the initial constraint that Tr HA > 0, i.e that the fourth triangle reconstructed
a posteriori is also a well-deﬁned hyperbolic triangle. However, it could also lead to an additional constraint, for
instance on the Gram matrix between the holonomies as suggested in [22].
We expect the sign violating sector to correspond to spherical triangles and tetrahedron, in which case the same
type of SU(2) closure constraints would allow to represent tetrahedra in both positive and negative curvature. We
understand that work in this direction has been recently presented in [22].

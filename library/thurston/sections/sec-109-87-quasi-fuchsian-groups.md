---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-109-87-quasi-fuchsian-groups
section_title: "Quasi-Fuchsian groups"
section_number: 8.7
pages: 206-214
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
to a point on ∂˜P0. If ¯π ∈∂˜P0 is dual to a plane π touching LΓ at x, then one of
the line segments ¯πx is also on ∂˜P0. This line segments consists of points dual to
planes touching LΓ at x and contained in a half-space bounded by π. The reader
may check that ˜P0 is convex. The natural metric of type (2, 1) in the exterior of S∞
is degenerate on ∂˜P0, since it vanishes on all line segments corresponding to a family
of planes tangent at S∞. Given a path α on ∂˜
MΓ, there is a dual path ¯α consisting
of points dual to planes just skimming MΓ along α. The length of ¯α is the same as
β(α).
8.33
Remark. The interested reader may verify that when N is a component of ∂MΓ
such that every leaf of γ ∩N is dense in γ ∩N, then the action of π1n on the
appropriate component of ∂˜P0 −LΓ is minimal (i.e., every orbit is dense).
This
action is approximated by actions of π1N as covering transformations on surfaces
just inside ∂˜P0.
8.7. Quasi-Fuchsian groups
Recall that a Fuchsian group (of type I) is a Kleinian group Γ whose limit set
LΓ is a geometric circle. Examples are the fundamental groups of closed, hyperbolic
surfaces. In fact, if the Fuchsian group Γ is torsion-free and has no parabolic elements,
then Γ is the group of covering transformations of a hyperbolic surface. Furthermore,
the Kleinian manifold OΓ = (H3 ∪DΓ)/Γ has a totally geodesic surface as a spine.
Note. The type of a Fuchsian group should not be confused with its type as a
Kleinian group. To say that Γ is a Fuchsian group of type I means that LΓ = S1,
but it is a Kleinian group of type II since DΓ̸ = ∅.
Thurston — The Geometry and Topology of 3-Manifolds
191
8. KLEINIAN GROUPS
Suppose M = N 2×I is a convex hyperbolic manifold, where N 2 is a closed surface.
Let Γ′ be the group of covering transformations of M, and let Γ be a Fuchsian group
coming from a hyperbolic structure on N. Γ and Γ′ are isomorphic as groups; we
want to show that their actions on the closed ball B3 are topologically conjugate.
Let MΓ and MΓ′ be the convex hull quotients (MΓ ≈N 2 and MΓ′ ≈N 2 × I).
Thicken MΓ and MΓ′ to strictly convex manifolds.
The thickened manifolds are
8.34
diﬀeomorphic, so by Proposition 8.3.4 there is a quasi-conformal homeomorphism of
B3 conjugating Γ to Γ′. In particular, LΓ′ is homeomorphic to a circle. Γ′, which has
convex hull manifold homeomorphic to N 2 × I and limit set ≈S1, is an example of
a quasi-Fuchsian group.
Definition 8.7.1. The Kleinian group Γ is called a quasi-Fuchsian group if LΓ
is topologically S1.
Proposition 8.7.2 (Marden). For a torsion-free Kleinian group Γ, the following
conditions are equivalent.
(i) Γ is quasi-Fuchsian.
(ii) DΓ has precisely two components.
(iii) Γ is quasi-conformally conjugate to a Fuchsian group.
Proof. Clearly (iii) =⇒(i) =⇒(ii). To show (ii) =⇒(iii), consider
OΓ = (H3 ∪DΓ)/Γ.
Suppose that no element of Γ interchanges the two components of DΓ. Then OΓ is a
three-manifold with two boundary components (labelled, for example, N1 and N2),
and
8.35
192
Thurston — The Geometry and Topology of 3-Manifolds
8.7. QUASI-FUCHSIAN GROUPS
Γ = π1(OΓ) ≈π1(N1) ≈π1(N2). By a well-known theorem about three-manifolds
(see Hempel for a proof), this implies that OΓ is homeomorphic to N1 × I. By the
above discussion, this implies that Γ′ is quasi-conformally conjugate to a Fuchsian
group.
A similar argument applies if OΓ has one boundary component; in that
case, OΓ is the orientable interval bundle over a non-orientable surface. The reverse
implication is clear.
□
Example 8.7.3 (Mickey mouse). Consider a hyperbolic structure on a surface of
genus two. Let us construct a deformation of the corresponding Fuchsian group by
bending along a single closed geodesci γ by an angle of π/2. This
8.36
will give rise to a quasi-Fuchsian group if the geodesic is short enough. We may
visualize the limit set by imagining bending a hyperbolic plane along the lifts of γ,
one by one.
Thurston — The Geometry and Topology of 3-Manifolds
193
8. KLEINIAN GROUPS
We want to understand how the geometry changes as we deform quasi-Fuchsian
groups. Even though the topology doesn’t change, geometrically things can become
very complicated. For example, given any ǫ > 0, there is a quasi-Fuchsian group Γ
whose limit set LΓ is ǫ-dense in S2, and there are limits of quasi-Fuchsian groups
with LΓ = S2.
Our goal here is to try to get a grasp of the geometry of the convex hull quotient
M = MΓ of a quasi-Fuchsian group Γ. MΓ is a convex hyperbolic manifold which is
homeomorphic to N 2 × I, and the two boundary components are hyperbolic surfaces
bent along geodesic laminations.
8.37
We also need to analyze intermediate surfaces in MΓ. For example, what kinds of
nice surfaces are embedded (or immersed) in MΓ? Are there isometrically embedded
cross sections? Are there cross sections of bounded area near any point in MΓ?
Here are some ways to map in surfaces.
(a) Take the abstract surface N 2, and choose a “triangulation” of N with one
vertex. Choose an arbitrary map of N into M. Then straighten the map (see §6.1).
194
Thurston — The Geometry and Topology of 3-Manifolds
8.7. QUASI-FUCHSIAN GROUPS
This is a fairly good way to map in a surface, since the surface is hyperbolic away from
the vertex. There may be positive curvature concentrated at the vertex, however,
since the sum of the angles around the vertex may be quite small. This map can be
changed by moving the image of the vertex in M or by changing the triangulation
on N.
8.38
(b) Here is another method, which insures that the map is not too bad near the
vertex. First pick a closed loop in N, and then choose a vertex on the loop. Now
extend this to a triangulation of N with one vertex. To map in N, ﬁrst map
in the loop to the unique geodesic in M in its free homotopy class (this uses a
homeomorphism of M to N × I). Now extend this as in (a) to a piecewise straight
map f : N →M. The sum of the angles around the vertex is at least 2π, since there
is a straight line segment going through the vertex (so the vertex cannot be spiked).
It is possible to have the sum of the angles > 2π, in which case there is negative
curvature concentrated near the vertex.
(c) Here is a way to map in a surface with constant negative curvature. Pick an
example, as in (b), of a triangulation of N coming from a closed geodesic, and map
8.39
N as in (b). Consider the isotopy obtained by moving the vertex around the loop
more and more. The loop stays the same, but the other line segments start spiraling
Thurston — The Geometry and Topology of 3-Manifolds
195
8. KLEINIAN GROUPS
around the loop, more and more, converging, in the limit, to a geodesic laminated
set. The surface N maps into M at each ﬁnite stage, and this carries over in the
limit to an isometric embedding of a hyperbolic surface. The triangles with an edge
on the ﬁxed loop have disappeared in the limit. Compare 3.9.
One can picture what is going on by looking upstairs at the convex hull H(LΓ).
The lift ˜f : ˜N →H(LΓ) of the map from the original triangulation (before isotoping
the vertex) is deﬁned as follows. First the geodesic (coming from the loop) and its
conjugates are mapped in (these are in the convex hull since their
8.40
endpoints are in LΓ). The line segments connect diﬀerent conjugates of the ge-
odesic, and the triangles either connect three distinct conjugates or two conjugates
(when the original loop is an edge of the triangle). As we isotope the vertex around
the loop, the image vertices slide along the geodesic (and its conjugates), and in
the limit the triangles become asymptotic (and the triangles connecting only two
conjugates disappear).
The above method works because the complement of the geodesic lamination
(obtained by spinning the triangulation) consists solely of asymptotic triangles. Here
is a more general method of mapping in a surface N by using geodesic laminations.
Definition 8.7.5. A geodesic lamination γ on hyperbolic surface S is complete
if the complementary regions in S −γ are all asymptotic triangles.
Proposition 8.7.6. Any geodesic lamination γ on a hyperbolic surface S can be
completed, i.e., γ can be extended to a complete geodesic lamination γ′ ⊃γ on S.
Proof. Suppose γ is not complete, and pick a complementary region A which is
not an asymptotic triangle. If A is simply connected, then it is a ﬁnite-sided asymp-
totic polygon, and it is easy to divide A into asymptotic triangles by adding simple
geodesics. If A is not simply connected, extend γ to a larger geodesic lamination by
adding a simple geodesic α in A
8.41
196
Thurston — The Geometry and Topology of 3-Manifolds
8.7. QUASI-FUCHSIAN GROUPS
(being careful to add a simple geodesic). Either α separates A into two pieces
(each of which has less area) or α does not separate A (in which case, cutting along
α reduces the rank of the homology. Continuing inductively, after a ﬁnite number of
steps A separates into asymptotic triangles.
□
Completeness is exactly the property we need to map in surfaces by using geodesic
laminations.
Proposition 8.7.7. Let S be an oriented hyperbolic surface, and Γ a quasi-
Fuchsian group isomorphic to π1S.
For every complete geodesic lamination γ on
S, there is a unique hyperbolic surface S′ ≈S and an isometric map f : S′ →MΓ
which is straight (totally geodesic) in the complement of γ. (γ here denotes the cor-
responding geodesic lamination on any hyperbolic surface homeomorphic to S.)
Remark. By an isometric map f : M1 →M2 from one Riemannian manifold to
another, we mean that for every rectiﬁable path αt in M1, f ◦αt is rectiﬁable and
8.42
has the same length as αt. When f is diﬀerentiable, this means that df preserves
lengths of tangent vectors. We shall be dealing with maps which are not usually
diﬀerentiable, however. Our maps are likely not even to be local embeddings. A
cross-section of the image of a surface mapped in by method (c) has two polygonal
spiral branches, if the closed geodesic corresponds to a covering transformation which
is not a pure translation:
Thurston — The Geometry and Topology of 3-Manifolds
197
8. KLEINIAN GROUPS
(This picture is obtained by considering triangles in H3 asymptotic to a loxo-
dromic axis, together with their translates.)
If the triangulation is spun in opposite directions on opposite sides of the geo-
desic, the polygonal spiral have opposite senses, so there are inﬁnitely many self-
intersections.
8.43
Proof. The hyperbolic surface ˜S′ is constructed out of pieces. The asymptotic
triangles in ˜S −˜γ are determined by triples of points on S1
∞. We have a canonical
identiﬁcation of S1
∞with LΓ; the corresponding triple of points in LΓ spans a triangle
in H3, which will be a piece of ˜S′. Similarly, corresponding to each leaf of ˜γ there is
a canonical line in H3. These triangles and lines ﬁt together just as on ˜S; from this
the picture of ˜S′ should be clear. Here is a formal deﬁnition. Let Pγ be the set of
all “pieces” of ˜γ, i.e., Pγ consists of all leaves of ˜γ, together with all components of
˜S −˜γ. Let Pγ have the (non-Hausdorﬀ) quotient topology. The universal cover ˜S′
198
Thurston — The Geometry and Topology of 3-Manifolds

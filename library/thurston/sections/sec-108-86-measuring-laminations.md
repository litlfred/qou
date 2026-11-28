---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-108-86-measuring-laminations
section_title: "Measuring laminations"
section_number: 8.6
pages: 204-206
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
8.29
Let S ⊂J consist of all elements g projecting to simple geodesics on S. Any
geodesic ⊂H2 which has a translate intersecting itself has a neighborhood with the
same property, hence S is closed.
If γ is any geodesic lamination on S, Let Sγ ⊂J be the set of lifts of leaves of
γ to H2. Sγ is a closed invariant subset of S. A closed invariant subset of C ⊂J
gives rise to a geodesic lamination if and only if all pairs of points of C are separated
by an imaginary (or 0) distance. If g ∈S, then the closure of its orbit, π1(S)g is
such a set, corresponding to the geodesic lamination ¯g of S. Every homeomorphism
between surfaces when lifted to H2 extends to S1
∞(by 5.9.5). This determines an
extension to J. Geodesic laminations are transferred from one surface to another via
this correspondence.
8.6. Measuring laminations
Let L be a lamination, so that it has local homeomorphisms φi : L∩Ui ≈Rn−k×Bi.
A transverse measure µ for L means a measure µi deﬁned on each local leaf space Bi,
in such a way that the coordinate changes are measure preserving. Alternatively one
may think of µ as a measure deﬁned on every k-dimensional submanifold transverse
to L, supported on T k ∩L and invariant under local projections along leaves of L. We
will always suppose that µ is ﬁnite on compact transversals. The simplest example
of a transverse measure arises when L is a closed submanifold; in this case, one can
take µ to count the number of intersections of a transversal with L.
8.30
We know that for a torsion-free Kleinian group Γ, ∂MΓ is a hyperbolic surface
bent along some geodesic lamination γ. In order to complete the picture of ∂MΓ,
we need a quantitative description of the bending. When two planes in H3 meet
along a line, the angle they form is constant along that line. The ﬂat pieces of ∂MΓ
meet each other along the geodesic lamination γ; the angle of meeting of two planes
generalizes to a transverse “bending” measure, β, for γ.
The measure β applied
to an arc α on ∂MΓ transverse to γ is the total angle of turning of the normal to
∂MΓ along α (appropriately interpreted when γ has isolated geodesics with sharp
bending). In order to prove that β is well-deﬁned, and that it determines the local
isometric embedding in H3, one can use local polyhedral approximations to ∂MΓ.
Local outer approximations to ∂MΓ can be obtained by extending the planes of local
ﬂat regions. Observe that when three planes have pairwise intersections in H3 but
no triple intersection, the dihedral angles satisfy the inequality
α + β ≤γ.
Thurston — The Geometry and Topology of 3-Manifolds
189
8. KLEINIAN GROUPS
8.31
(The diﬀerence γ −(α +β) is the area of a triangle on the common perpendicular
plane.) From this it follows that as outer polyhedral approximations shrink toward
MΓ, the angle sum corresponding to some path α on ∂MΓ is a monotone sequence,
converging to a value β(α). Also from the monotonicity, it is easy to see that for
short paths αt, [0 ≤t ≤1], β(α) is a close approximation to the angle between the
tangent planes at α0 and α1. This implies that the hyperbolic structure on ∂MΓ,
together with the geodesic lamination γ and the transverse measure β, completely
determines the hyperbolic structure of NΓ in a neighborhood of ∂MΓ.
The bending measure β has for its support all of γ. This puts a restriction on the
structure of γ: every isolated leaf L of γ must be a closed geodesic on ∂MΓ. (Other-
wise, a transverse arc through any limit point of L would have inﬁnite measure.) This
limits the possibilities for the intersection of a transverse arc with γ to a Cantor set
and/or a ﬁnite set of points.
When γ contains more than one closed geodesic, there is obviously a whole family
of possibilities for transverse measures. There are (probably atypical) examples of
families of distinct transverse measures which are not multiples of each other even for
certain geodesic laminations such that every leaf is dense. There are many other ex-
amples which possess unique transverse measures, up to constant multiples. Compare
Katok.
8.32
Here is a geometric interpretation for the bending measure β in the Klein model.
Let P0 be the component of PΓ containing NΓ (recall deﬁnition 8.3.5). Each point in
˜P0 outside S∞is dual to a plane which bounds a half-space whose intersection with
S∞is contained in DΓ. ∂˜P0 consists of points dual to planes which meet LΓ in at
least one point. In particular, each plane meeting ˜
MΓ in a line or ﬂat of ∂˜
MΓ is dual
190
Thurston — The Geometry and Topology of 3-Manifolds

---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-105-83-convex-hyperbolic-manifolds
section_title: "Convex hyperbolic manifolds"
section_number: 8.3
pages: 191-195
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
The limit set of a group action is determined by a limiting process, so that it
is often hard to “know” the limit set directly. The condition that a given group
action is discrete involves inﬁnitely many group elements, so it is diﬃcult to verify
directly. Thus it is important to have a concrete object, satisfying concrete conditions,
corresponding to a discrete group action.
176
Thurston — The Geometry and Topology of 3-Manifolds
8.3. CONVEX HYPERBOLIC MANIFOLDS
We consider for the present only groups acting freely.
Definition 8.3.1. A complete hyperbolic manifold M with boundary is convex
if every path in M is homotopic (rel endpoints) to a geodesic arc.
(The degenerate
8.10
case of an arc which is a single point may occur.)
Proposition 8.3.2. A complete hyperbolic manifold M is convex if and only if
the developing map D : ˜
M →Hn is a homeomorphism to a convex subset of Hn.
Proof. If ˜
M is a convex subset S of Hn, then it is clear that M is convex, since
any path in M lifts to a path in S, which is homotopic to a geodesic arc in S, hence
in M.
If M is convex, then D is 1 −1, since any two points in ˜
M may be joined by a
path, which is homotopic in M and hence in ˜
M to a geodesic arc. D must take the
endpoints of a geodesic arc to distinct points. D( ˜
M) is clearly convex.
□
We need also a local criterion for M to be convex. We can deﬁne M to be locally
convex if each point
x ∈M has a neighborhood isometric to a convex subset of Hn. If x ∈∂M, then x
will be on the boundary of this set. It is easy to convince oneself that local convexity
implies convexity: picture a bath and imagine straightening it out. Because of local
8.11
convexity, one never needs to push it out of ∂M. To make this a rigorous argument,
given a path p of length l there is an ǫ such that any path of length ≤ǫ intersecting
Nl(p0) is homotopic to a geodesic arc. Subdivide p into subintervals of length between
ǫ/4 and ǫ/2. Straighten out adjacent pairs of intervals in turn, putting a new division
point in the middle of the resulting arc unless it has length ≤ǫ/2. Any time an
interval becomes too small, change the subdivision. This process converges, giving a
homotopy of p to a geodesic arc, since any time there are angles not close to π, the
homotopy signiﬁcantly shortens the path.
Thurston — The Geometry and Topology of 3-Manifolds
177
8. KLEINIAN GROUPS
This give us a very concrete object corresponding to a Kleinian group: a complete
convex hyperbolic three-manifold M with non-empty boundary.
Given a convex
manifold M, we can deﬁne H(M) to be the intersection of all convex submanifolds
M ′ of M such that π1M ′ →π1M is an isomorphism. H(M) is clearly the same as
8.12
HLπ1(M)/π1(M). H(M) is a convex manifold, with the same dimension as M except
in degenerate cases.
Proposition 8.3.3. If M is a compact convex hyperbolic manifold, then any
small deformation of the hyperbolic structure on M can be enlarged slightly to give a
new convex hyperbolic manifold homeomorphic to M.
Proof. A convex manifold is strictly convex if every geodesic arc in M has in-
terior in the interior of M. If M is not already strictly convex, it can be enlarged
slightly to make it strictly convex. (This follows from the fact that a neighborhood
of radius ǫ about a hyperplane is strictly convex.)
Thus we may assume that M ′ is a hyperbolic structure that is a slight deformation
of a strictly convex manifold M. We may assume that our deformation M ′ is small
178
Thurston — The Geometry and Topology of 3-Manifolds
8.3. CONVEX HYPERBOLIC MANIFOLDS
enough that it can be enlarged to a hyperbolic manifold M ′′ which contains a 2ǫ-
neighborhood of M ′. Every arc of length l greater than ǫ in M has the middle (l −ǫ)
some uniform distance δ from ∂M; we may take our deformation M ′ of M small
8.13
enough that such intervals in M ′ have the middle l−ǫ still in the interior of M ′. This
implies that the union of the convex hulls of intersections of balls of radius 3ǫ with
M ′ is locally convex, hence convex.
□
The convex hull of a uniformly small deformation of a uniformly convex manifold
is locally determined.
Remark. When M is non-compact, the proof of 8.3.3 applies provided that M
has a uniformly convex neighborhood and we consider only uniformly small deforma-
tions. We will study deformations in more generality in §
.
Proposition 8.3.4. Suppose M n
1 and M n
2 are strictly convex, compact hyperbolic
manifolds and suppose φ : M n
1 →M n
2 is a homotopy equivalence which is a diﬀeo-
morphism on ∂M1. Then there is a quasi-conformal homeomorphism f : Bn →Bn
of the Poincar´e disk to itself conjugating π1M1 to π1M2. f is a pseudo-isometry on
Hn.
8.14
Proof. Let ˜φ be a lift of φ to a map from ˜
M1 to ˜
M2. We may assume that ˜φ is
already a pseudo-isometry between the developing images of M1 and M2. Each point
p on ∂˜
M1 and ∂˜
M2 has a unique normal ray γp; if x ∈γp has distance t from ∂˜
M1
let f(x) be the point on γ˜φ(p) a distance t from ∂˜
M2. The distance between points at
a distance of t along two normal rays γp1 and γp2 at nearby points is approximately
cosh t + α sinh t, where d is the distance and θ is the angle between the normals of p1
and p2. From this it is evident that f is a pseudo-isometry extending to ¯φ.
□
Associated with a discrete group Γ of isometries of Hn, there are at least four
distinct and interesting quotient spaces (which are manifolds when Γ acts freely ).
Let us name them:
Definition 8.3.5.
Thurston — The Geometry and Topology of 3-Manifolds
179
8. KLEINIAN GROUPS
MΓ = H(LΓ)/Γ , the convex hull quotient.
NΓ = Hn/Γ, the complete hyperbolic manifold without boundary.
OΓ = (Hn ∪DΓ)/Γ, the Kleinian manifold.
PΓ = (Hn ∪DΓ ∪WΓ)/Γ. Here WΓ ⊂Pn is the set of points in the projective
model dual to planes in Hn whose intersection with S∞is contained in DΓ.
We have inclusions H(NΓ) = MΓ ⊂NΓ ⊂OΓ ⊂PΓ. It is easy to derive the fact that
Γ acts properly discontinuously on Hn ∪DΓ ∪WΓ from the proper discontinuity on
Hn ∪DΓ. MΓ, NΓ and OΓ have the same homotopy type. MΓ and OΓ are home-
omorphic except in degenerate cases, and NΓ = int(OΓ) PΓ is not always connected
8.15
when LΓ is not connected.

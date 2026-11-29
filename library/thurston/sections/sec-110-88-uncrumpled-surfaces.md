---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-110-88-uncrumpled-surfaces
section_title: "Uncrumpled surfaces"
section_number: 8.8
pages: 214-219
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
is deﬁned ﬁrst, to consist of ordered pairs (x, p), where p ∈Pγ and x is an element
of the piece of H3 corresponding to p. Γ acts on this space ˜S′ in an obvious way;
the quotient space is deﬁned to be S′. It is not hard to ﬁnd local coordinates for S′,
showing that it is a (Hausdorﬀ) surface.
8.44
An appeal to geometric intuition demonstrates that S′ is a hyperbolic surface,
mapped isometrically to MΓ, straight in the complement of γ. Uniqueness is evident
from consideration of the circle at ∞.
□
Remark. There are two approaches which a reader who prefers more formal
proofs may wish to check. The ﬁrst approach is to verify 8.7.7 ﬁrst for laminations
all of whose leaves are either isolated or simple limits of other leaves (as in (c)), and
then extend to all laminations by passing to limits, using compactness properties of
uncrumpled surfaces (§8.8). Alternatively, he can construct the hyperbolic structure
on S′ directly by describing the local developing map, as a limit of maps obtained by
considering only ﬁnitely many local ﬂat pieces. Convergence is a consequence of the
ﬁnite total area of the ﬂat pieces of S′.
8.8. Uncrumpled surfaces
There is a large qualitative diﬀerence between a crumpled sheet of paper and one
which is only wrinkled or crinkled. Crumpled paper has fold lines or bending lines
going any which way, often converging in bad points.
Thurston — The Geometry and Topology of 3-Manifolds
199
8. KLEINIAN GROUPS
8.45
Definition 8.8.1. An uncrumpled surface in a hyperbolic three-manifold N is
a complete hyperbolic surface S of ﬁnite area, together with an isometric map f :
S →N such that every x ∈S is in the interior of some straight line segment which
is mapped by f to a straight line segment. Also, f must take every cusp of S to a
cusp of N.
The set of uncrumpled surfaces in N has a well-behaved topology, in which two
surfaces f1 : S1 →N and f2 : S2 →N are close if there is an approximate isometry
φ : S1 →S2 making f1 uniformly close to f2 ◦φ. Note that the surfaces have no
preferred coordinate systems.
Let γ ⊂S consist of those points in the uncrumpled surfaces which are in the
interior of unique line segments mapped to line segments.
Proposition 8.8.2. γ is a geodesic lamination. The map f is totally geodesic in
the complement of γ.
Proof. If x ∈S −γ, then there are two transverse line segments through x
mapped to line segments. Consider any quadrilateral about x with vertices on these
segments; since f does not increase distances, the quadrilateral must be mapped to
a plane. Hence, a neighborhood of x is mapped to a plane.
8.46
200
Thurston — The Geometry and Topology of 3-Manifolds
8.8. UNCRUMPLED SURFACES
Consider now any point x ∈γ, and let α be the unique line segment through
x which is mapped straight. Let α be extended indeﬁnitely on S. Suppose there
were some point y on α in the interior of some line segment β̸ ⊂α which is mapped
straight. One may assume that the segment xy of α is mapped straight. Then, by
considering long skinny triangles with two vertices on β and one vertex on α, it would
follow that a neighborhood of x is mapped to a plane—a contradiction.
Thus, the line segments in γ can be extended indeﬁnitely without crossings, so γ
must be a geodesic lamination.
□
If U = S
f
−→N is an uncrumpled surface, then this geodesic lamination γ ⊂S
(which consists of points where U is not locally ﬂat) is the wrinkling locus ω(U).
The modular space M(S) of a surface S of negative Euler characteristic is the
space of hyperbolic surfaces with ﬁnite area which are homeomorphic to S. In other
words, M(S) is the Teichm¨uller space T(S) modulo the action of the group of home-
8.47
omorphisms of S.
Proposition 8.8.3 (Mumford). For a surface S, the set Aǫ ⊂M(S) consisting
of surfaces with no geodesic shorter than ǫ is compact.
Proof. By the Gauss–Bonnet theorem, all surfaces in M(S) have the same area.
Every non-compact component of S(0,ǫ] is isometric to a standard model, so the result
follows as the two-dimensional version of a part of 5.12. (It is also not hard to give
a more direct speciﬁcally two-dimensional geometric argument.)
□
Denote by U(S, N) the space of uncrumpled surfaces in N homeomorphic to S
with π1(S) →π1(N) injective. There is a continuous map U(S, N) →M(S) which
forgets the isometric map to N.
The behavior of an uncrumpled surface near a cusp is completely determined by
its behavior on some compact subset. To see this, ﬁrst let us prove
Proposition 8.8.4. There is some ǫ such that for every hyperbolic surface S
and every geodesic lamination γ on S, the intersection of γ with every non-compact
component of S(0,ǫ] consists of lines tending toward that cusp.
Thurston — The Geometry and Topology of 3-Manifolds
201
8. KLEINIAN GROUPS
8.48
Proof. Thus there are uniform horoball neighborhoods of the cusps of uncrum-
pled surfaces which are always mapped as cones to the cusp point. Uniform con-
vergence of a sequence of uncrumpled surfaces away from the cusp points implies
uniform convergence elsewhere.
□
Proposition 8.8.5. Let K ⊂N be a compact subset of a complete hyperbolic
manifold N. For any surface S0, let W ⊂U(S0, N) be the subset of uncrumpled
surfaces S
f
−→N such that f(S) intersects K, and satisfying the condition
(np) π1(f) takes non-parabolic elements of π1S to non-parabolic elements of π1N.
Then W is compact.
Proof. The ﬁrst step is to bound the image of an uncrumpled surface, away
from its cusps.
Let ǫ be small enough that for every complete hyperbolic three-manifold M,
components of M(0,ǫ] are separated by a distance of at least (say) 1. Since the area
of surfaces in U(S0, N) is constant, there is some number d such that any two points
in an uncrumpled surface S can be connected (on S) by a path p such that p ∩S[ǫ,∞)
has length ≤d.
If neither point lies in a non-compact component of S(0,ǫ], one can assume, further-
more, that p does not intersect these components. Let K′ ⊂N be the set of points
which are connected to K by paths whose total length outside compact components
of N(0,ǫ] is bounded by d. Clearly K′ is compact and an uncrumpled surface of W
must have image in K′, except for horoball neighborhoods of its cusps.
8.49
Consider now any sequence S1, S2, . . . in W. Since each short closed geodesic in Si
is mapped into K′, there is a lower bound ǫ′ to the length of such a geodesic, so by 8.8.3
we can pass to a subsequence such that the underlying hyperbolic surfaces converge
in M(S). There are approximate isometries φi : S →Si. Then the compositions
fi◦φi : S →N are equicontinuous, hence there is a subsequence converging uniformly
on S[ǫ,∞).
The limit is obviously an uncrumpled surface.
[To make the picture
202
Thurston — The Geometry and Topology of 3-Manifolds
8.8. UNCRUMPLED SURFACES
clear, one can always pass to a further subsequence to make sure that the wrinkling
laminations γi of Si converge geometrically.]
□
Corollary 8.8.6.
(a) Let S be any closed hyperbolic surface, and N any
closed hyperbolic manifold. There are only ﬁnitely many conjugacy classes
of subgroups G ⊂π1N isomorphic to π1S.
(b) Let S be any surface of ﬁnite area and N any geometrically ﬁnite hyperbolic
three-manifold. There are only ﬁnitely many conjugacy classes of subgroups
G ⊂π1N isomorphic to π1S by an isomorphism which preserves parabolicity
(in both directions).
Proof. Statement (a) is contained in statement (b).
The conjugacy class of
every subgroup G is represented by a homotopy class of maps of S into N, which is
homotopic to an uncrumpled surface (say, by method (c) of §8.7). Nearby uncrumpled
surfaces represent the same conjugacy class of subgroups. Thus we have an open
cover of the space W by surfaces with conjugate subgroups; by 8.8.5, this is a ﬁnite
subcover.
□
8.50
Remark. If non-parabolic elements of π1S are allowed to correspond to parabolic
elements of π1N, then this statement is no longer true.
In fact, if S
f
−→N is any surface mapped into a hyperbolic manifold N of ﬁnite
volume such that a non-peripheral simple closed curve γ in S is homotopic to a cusp
of N, one can modify f in a small neighborhood of γ to wrap this annulus a number
of times around the cusp. This is likely to give inﬁnitely many homotopy classes of
surfaces in N.
In place of 8.8.5, there is a compactness statement in the topology of geometric
convergence provided each component of S[ǫ,∞) is required to intersect K. One would
allow S to converge to a surface where a simple closed geodesic is pinched to yield a
pair of cusps. From this, one deduces that there are ﬁnitely many classes of groups G
Thurston — The Geometry and Topology of 3-Manifolds
203
8. KLEINIAN GROUPS
isomorphic to S up to the operations of conjugacy, and wrapping a surface carrying
G around cusps.
Haken proved a ﬁniteness statement analogous to 8.8.6 for embedded incompress-
ible surfaces in atoroidal Haken manifolds.

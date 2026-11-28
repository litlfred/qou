---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-095-63-gromovs-proof-of-mostows-theorem
section_title: "Gromov’s proof of Mostow’s Theorem"
section_number: 6.3
pages: 144-148
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
Proof. Construct copies of simplices σE centered at a point x0 ∈H3 by drawing
the four rays from a point x0 through the vertices of an ideal regular simplex σ∞
centered at x0. The simplex whose vertices are on these rays, a distance D from x0,
is isometric to σE for some E. Let C be the distance from x0 to any face of this
simplex. The derivative dv(σE)/dD is less than the area of ∂σE times the maximal
normal velocity of a face of σE. If α is the angle between such a face and the ray
through x0, we have
dv(σE)
dD
< 2π sin α.
From the hyperbolic law of sines (2.6.16) sin α = sinh C/ sinh D, showing that dv(σI)/dD
decreases exponentially with D (since sinh C is bounded). The corresponding state-
ment for E follows since asymptotically, E ∼2D + constant.
□
6.14
Lemma 6.4.2. Any simplex with volume close to v3 has all dihedral angles close
to 60◦.
Proof. Such a simplex is properly contained in an ideal simplex with any two
face planes the same, so with one common dihedral angle. 6.4.2 follows form ???
□
Lemma 6.4.3. There is some constant C such that for every simplex σ with volume
near v3 and for any angle β on a face of σ,
v3 −v(σ) ≥Cβ2.
Proof. If the vertex v has a face angle of β, ﬁrst enlarge σ so that the other
three vertices are at ∞, without changing a neighborhood of v. Now prolong one of
Thurston — The Geometry and Topology of 3-Manifolds
131
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
the edges through v to S2
∞, and push v out along this edge. The new spike added
to σ beyond v has thickness at v estimated by a linear function of β (from 2.6.12),
6.15
so its volume is estimated by a quadratic function of β. (This uses the fact that a
cross-section of the spike is approximately an equilateral triangle.)
□
Lemma 6.4.4. For every point x0 in M1, and almost every ray r through x0, f1(r)
converges to a point on S2
∞.
Proof. Let x0 ∈H3, and let r be some ray emanating from x0. Let the simplex
σi (with all edges having length i) be placed with a vertex at x0 and with one edge
on r, and let τi be a simplex agreeing with σi in a neighborhood of x0 but with the
edge on r lengthened, to have length i + 1.
The volume of σi and τi ⊃σi deviate from the supremal value by an amount
ǫi decreasing exponentially with i, so smearM1 τi and smearM1 σi are very eﬃcient
cycles representing a multiple of [M1].
Since v(M1) = | deg f| v(M2), the cycles
straight f∗smearM1 σi and straight f∗smearM1 τi must also be very eﬃcient. In other
words, for all but a set of measure at most v(M1)ǫi/v3 of simplices σ in smear σi (or
near smear τi), the simplex straight fσ must have volume ≥v3 −ǫi.
6.16
Let B be a ball around x0 which embeds in Mi.
The chains smearB σi and
smearB τi correspond to the measure for smearM σi and smearM τi restricted to those
singular simplices with the ﬁrst vertex in the image of B in M1. Thus for all but a
set of measure at most
2v(M1)/v3
 P∞
i=i0 ǫi of isometries I with take x0 to B, all
simplices I(σi) and I(τi) for all i > i0 are mapped to simplices straight ˜f smearB σ
with volume ≥v3 −ǫi. By 6.4.3, the sum of all face angles of the image simplices
is a geometically convergent series. It follows that for all but a set of small measure
of rays r emanating from points in B, f(r) converges to a point on S2
∞; in fact, by
letting i0 →∞, it follows that for almost every ray r emanating from points in B,
˜f(r) converges. Then there must be a point x′ in B such that for almost every ray r
emanating from x′, ˜f(r) converges. Since each ray emanating from a point in H3 is
asymptotic to some ray emanating from x′, this holds for rays through all points in
H3.
□
132
Thurston — The Geometry and Topology of 3-Manifolds
6.3. GROMOV’S PROOF OF MOSTOW’S THEOREM
Remark. This measurable extension of ˜f to S2
∞actually exists under very general
circumstances, with no assumption on the volume of M1 and M2. The idea is that if
g is a geodesic in M1, ˜f(g) behaves like a random walk on ˜
M2. Almost every random
walk in hyperbolic space converges to a point on Sn−1
∞. (Moral: always carry a map
when you are in hyperbolic space!)
Lemma 6.4.5. The measurable extension of ˜f to S2
∞carries the vertices of almost
every positively oriented ideal regular simplex to the vertices of another positively
oriented ideal regular simplex.
Proof. Consider a point x0 in H3 and a ball B about x0 which embeds in M,
as before. Let σi be centered at x0. As before, for almost all isometries I which take
6.17
x0 to B, the sequence {straight ˜f ◦I ◦σi} has volume converging to v3, and all four
vertices converging to S2
∞.
If for almost all I these four vertices converge to distinct points, we are done.
Otherwise, there is a set of positive measure of ideal regular simplices such that the
image of the vertex set of σ is degenerate: either all four vertices are mapped to the
same point, or three are mapped to one point and the fourth to an arbitrary point.
We will show this is absurd. If the degenerate cases occur
with positive measure, there is some pair of points v0 and v1 with ˜f(v0) = ˜f(v1)
such that for almost all regular ideal simplices spanned by v0, v1, v2, v3, either ˜f(v2) =
˜f(v0) or ˜f(v3) = ˜f(v0). Thus, there is a set A of positive measure with ˜f(A) a single
point. Almost every regular ideal simplex with two vertices in A has one other vertex
in A. It is easy to conclude that A must be the entire sphere. (One method is to use
ergodicity as in the proof of 6.4 which will follow.) The image point ˜f(A) is invariant
under covering transformations of M1. This implies that the image of π1M1 in π1M2
has a ﬁxed point on S∞, which is absurd.
□
We resume the proof of 6.4 here. It follows from 6.4.5 that there is a vertex v0 such
that for almost all regular ideal simplices spanned by v0, v1, v2, v3, the image vertices
span a regular ideal simplex. Arrange v0 and ˜f(v0) to be the point at inﬁnity in the
6.18
upper half-space model. Three other points v1, v2, v3 span a regular ideal simplex
with v0 if and only if they span an equilateral triangle in the plane, E2. By changing
coordinates, we may assume that f maps vertices of almost all equilateral triangles
parallel to the x-axis to the vertices of an equilateral triangle in the plane. In complex
Thurston — The Geometry and Topology of 3-Manifolds
133
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
notation, let ω =
3√−1, so that 0, 1, ω span an equilateral triangle. For almost all
z ∈C, the entire countable set of triangles spanned by vertices of the form z + 2−kn,
z + 2−k(n + 1), z + 2−k(n + ω), for k, n ∈Z, are mapped to equilateral triangles.
Then the map ˜f must take the form
˜f
z + 2−k(n + mω)

= g(z) + h(z) · 2−k(n + mω),
k, n, m ∈Z,
for almost all z. The function h is invariant a.e. by the dense group T of translations
of the form z 7→z +2−k(n+mω). This group is ergodic, so h is constant a.e. Similar
reasoning now shows that g is constant a.e., so that f is essentially a fractional linear
transformation on the sphere S2
∞. Since ˜f ◦Tα = Tf∗α ◦˜f, this shows that π1M1 is
conjugate, in Isom(H3), to a subgroup of π1M2.
□
6.19
6.5. Manifolds with Boundary
There is an obvious way to extend Gromov’s invariant to manifolds with boundary,
as follows. If M is a manifold and A ⊂M a submanifold, the relative chain group
Ck(M, A) is deﬁned to be the quotient Ck(M)/Ck(A).
The norm on Ck(M) goes
over to a norm on Ck(M, A): the norm ∥µ∥of an element of Ck(M, A) is the total
variation of µ restricted to the set of singular simplices that do not lie in A. The
norm ∥γ∥of a homology class γ ∈Hk(M, A) is deﬁned, as before, to be the inﬁmal
norm of relative cycles representing γ. Gromov’s invariant of a compact, oriented
manifold with boundary (M, ∂M) is

[M, ∂M]

, where [M, ∂M] denotes the relative
fundamental cycle.
There is a second interesting deﬁnition which makes sense in an important special
case.
For concreteness, we shall deal only with the case of three-manifold whose
boundary consists of tori. For such a manifold M, deﬁne
∥[M, ∂M] ∥0 = lim
a→0 inf{∥z∥|z straight [M, ∂M] and ∥∂Z∥≤a}.
Observe that ∂z represents the fundamental cycle of ∂M, so that a necessary condi-
tion for this deﬁnition to make sense is that ∥[∂M] ∥= 0. This is true in the present
situation that ∂M consists of tori, since the torus admits self-maps of degree > 1.
134
Thurston — The Geometry and Topology of 3-Manifolds

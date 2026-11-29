---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-093-6-gromovs-invariant-and-the-volume-of-a-hyperbol
section_title: "Gromov’s invariant and the volume of a hyperbolic manifold"
section_number: 6
pages: 137-138
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
Example. The n-sphere n ≥1 admits maps f : Sn →Sn of degree 2 (and
higher). As a consequence of 6.1.2 ∥[Sn] ∥= 0. More explicitly, one may picture a
sequence {zi} representing the fundamental class of S1, where zi is ( l
i)σi and σi wraps
a 1-simplex i times around S1. Since ∥zi∥= 1
i , ∥[S1] ∥= 0.
As a trivial example, ∥[S0] ∥= 2.
Consider now the case of a complete hyperbolic manifold M n. Any k + 1 points
v0, . . . , vk in ˜
M n = Hn determine a straight k-simplex σv0,...,vk : ∆k →Hn, whose
image is the convex hull of v0, . . . , vk. There are various ways to deﬁne canonical
parametrizations for σv0,...,vk; here is an explicit one. Consider the quadratic form
6.3
model for Hn (§2.5). In this model, v0, . . . , vk become points in Rn+1, so they deter-
mine an aﬃne simplex α. [In barycentric coordinates, α(t0, . . . , tk) = P tivi. This
parametrization is natural with respect to aﬃne maps of Rn+1]. The central projec-
tion from O of α back to one sheet of hyperboloid Q = x2
1+· · ·+x2
n−x2
n+1 = −1 gives
a parametrized straight simplex σv0,...,vk in Hn, natural with respect to isometries of
Hn.
Any singular simplex τ : ∆k →M can be lifted to a singular simplex ˜τ in
˜
M = Hn, since ∆k is simply connected. Let straight (˜τ) be the straight simplex with
the same vertices as ˜τ and let straight(τ) be the projection of ˜τ back to M. Since the
straightening operation is natural, straight(τ) does not depend on the lift ˜τ. Straight
extends linearly to a chain map
straight : C∗(M) →C∗(M),
chain homotopic to the identity. (The chain homotopy is constructed from a canon-
ical homotopy of each simplex τ to straight(τ).) It is clear that for any chain c,
∥straight (c)∥≤∥c∥. Hence, in the computation of the norm of a homology class in
M, it suﬃces to consider only straight simplices.
6.3
Proposition 6.1.4. There is a ﬁnite supremum vk to the k-dimensional volume
of a straight k-simplex in hyperbolic space Hn provided k̸ = 1.
124
Thurston — The Geometry and Topology of 3-Manifolds

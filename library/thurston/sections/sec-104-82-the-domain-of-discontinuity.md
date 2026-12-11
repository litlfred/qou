---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-104-82-the-domain-of-discontinuity
section_title: "The domain of discontinuity"
section_number: 8.2
pages: 189-191
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
The domain of discontinuity for a discrete group Γ is deﬁned to be DΓ = Sn−1
∞−LΓ.
A discrete subgroup of PSL(2, C) whose domain of discontinuity is non-empty is called
a Kleinian group. (There are actually two ways in which the term Kleinian group is
generally used. Some people refer to any discrete subgroup of PSL(2, C) as a Kleinian
group, and then distinguish between a type I group, for which LΓ = S2
∞, and a type II
group, where DΓ̸ = ∅. As a ﬁeld of mathematics, it makes sense for Kleinian groups
to cover both cases, but as mathematical objects it seems useful to have a word to
distinguish between these cases DΓ̸ = ∅and DΓ = ∅.)
We have seen that the action of Γ on LΓ is minimal—it mixes up LΓ as much as
possible. In contrast, the action of Γ on DΓ is as discrete as possible.
Definition 8.2.1. If Γ is a group acting on a locally compact space X, the action
is properly discontinuous if for every compact set K ⊂X, there are only ﬁnitely many
γ ∈Γ such that γK ∩K̸ = ∅.
Another way to put this is to say that for any compact set K, the map Γ×K →X
given by the action is a proper map, where Γ has the discrete topology. (Otherwise
8.6
there would be a compact set K′ such that the preimage of K′ is non-compact. Then
inﬁnitely many elements of Γ would carry K ∪K′ to itself.)
Proposition 8.2.2. If Γ acts properly discontinuously on the locally compact
Hausdorﬀspace X, then the quotient space X is Hausdorﬀ. If the action is free, the
quotient map X →X/Γ is a covering projection.
Proof. Let x1, x2 ∈X be points on distinct orbits of Γ. Let N1 be a compact
neighborhood of x1. Finitely many translates of x2 intersect N1, so we may assume
N1 is disjoint from the orbit of x2. Then S
γ∈Γ γN1 gives an invariant neighborhood
of x1 disjoint from x2. Similarly, x2 has an invariant neighborhood N2 disjoint from
N1; this shows that X/Γ is Hausdorﬀ.
If the action of Γ is free, we may ﬁnd,
again by a similar argument, a neighborhood of any point x which is disjoint from
all its translates. This neighborhood projects homeomorphically to X/Γ. Since Γ
acts transitively on the sheets of X over X/Γ, it is immediate that the projection
X →X/Γ is an even covering, hence a covering space.
□
Proposition 8.2.3. If Γ is a discrete group of isometries of Hn, the action of Γ
on DΓ (and in fact on Hn ∪DΓ) is properly discontinuous.
174
Thurston — The Geometry and Topology of 3-Manifolds
8.2. THE DOMAIN OF DISCONTINUITY
Proof. Consider the convex hull H(LΓ).
There is a retraction r of the ball
Hn ∪S∞to H(LΓ) deﬁned as follows.
8.7
If x ∈H(LΓ), r(x) = x. Otherwise, map x to the nearest point of H(LΓ). If
x is an inﬁnite point in DΓ, the nearest point is interpreted to be the ﬁrst point of
H(LΓ) where a horosphere “centered” about x touches LΓ. This point r(x) is always
uniquely deﬁned
because H(LΓ) is convex, and spheres or horospheres about a point in the ball are
strictly convex. Clearly r is a proper map of Hn ∪DΓ to H(LΓ) −LΓ. The action of
Γ on H(LΓ) −LΓ is obviously properly discontinuous, since Γ is a discrete group of
isometries of H(LΓ) −LΓ; the property of Hn ∪DΓ follows immediately.
□
Remark. This proof doesn’t work for certain elementary groups; we will ignore
such technicalities.
It is both easy and common to confuse the deﬁnition of properly discontinuous
with other similar properties. To give two examples, one might make these deﬁnitions:
Definition 8.2.4. The action of Γ is wandering if every point has a neighborhood
N such that only ﬁnitely many translates of N intersect N.
Definition 8.2.5. The action of Γ has discrete orbits if every orbit of Γ has an
empty limit set.
Proposition 8.2.6. If Γ is a free, wandering action on a Hausdorﬀspace X, the
projection X →X/Γ is a covering projection.
Proof. An exercise.
□
Warning. Even when X is a manifold, X/Γ may not be Hausdorﬀ. For instance,
consider the map
L : R2 −0 →R2 −0
L (x, y) = (2x, 1
2y).
Thurston — The Geometry and Topology of 3-Manifolds
175
8. KLEINIAN GROUPS
It is easy to see this is a wandering action. The quotient space is a surface with
fundamental group Z ⊕Z. The surface is non-Hausdorﬀ, however, since points such
8.9
as (1, 0) and (0, 1) do not have disjoint neighborhoods.
Such examples arise commonly and naturally; it is wise to be aware of this phe-
nomenon.
The property that Γ has discrete orbits simply means that for every pair of points
x, y in the quotient space X/Γ, x has a neighborhood disjoint from y. This can occur,
for instance, in a l-parameter family of Kleinian groups Γt, t ∈[0, 1]. There are
examples where Γt = Z, and the family deﬁnes the action of Z on [0, 1] × H3 with
discrete orbits which is not a wandering action. See § . It is remarkable that the
action of a Kleinian group on the set of all points with discrete orbits is properly
discontinuous.

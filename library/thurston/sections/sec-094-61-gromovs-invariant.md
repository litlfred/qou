---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-094-61-gromovs-invariant
section_title: "Gromov’s invariant"
section_number: 6.1
pages: 138-144
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
Proof. It suﬃces to consider ideal simplices with all vertices on S∞, since any
ﬁnite simplex ﬁts inside one of these. For k = 2, there is only one ideal simplex up to
isometry. We have seen that 2 copies of the ideal triangle ﬁt inside a compact surface
(§3.9). Thus it has ﬁnite volume, which equals π by the Gauss-Bonnet theorem.
When k = 3, there is an eﬃcient formula for the computation of the volume of an
ideal 3-simplex; see Milnor’s discussion of volumes in chapter 7. The volume of such
simplices attains its unique maximum at the regular ideal simplex, which has all
angles equal to 60◦. Thus we have the values
6.1.5.
v2 = 3.1415926 . . . = π
v3 = 1.0149416 . . .
It is conjectured that in general, vk is the volume of the regular ideal k-simplex; if so,
Milnor has computations for more values, and a good asymptotic formula as k →∞.
In lieu of a proof of this conjecture, an upper bound can be obtained for vk from the
inductive estimate
6.1.6.
vk < vk−1
k −1.
To prove this, consider any ideal k-simplex σ in Hk. Arrange σ so that one of its
vertices is the point at ∞in the upper half-space model, so that σ looks like a
triangular chimney lying above a k −1 face σ0 of σ.
6.5
Let dW k be the Euclidean volume element, so hyperbolic volume is dV k =
( 1
xk )kdW k.
Let τ denote the projection of σ0 to En−1, and let h(x) denote the
Euclidean height of σ0 above the point x ∈τ. The volume of σ is
v(σ) =
Z
τ
Z ∞
h
t−k dt dW k−1
Thurston — The Geometry and Topology of 3-Manifolds
125
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
(where dW k−1 is the Euclidean k −1 volume element for τ). Integrating, we obtain
(k −1) v(σ) =
Z
τ
h−(k−1) dW k−1.
The volume of σ0 is obtained by a similar integral, where dW k−1 is replaced by
the Euclidean volume element for σ, which is never smaller than dW k−1. We have
(k −1)v(σ) < v(σ0) ≤vk−1.
□
We are now ready to ﬁnd non-trivial examples for Gromov’s invariant:
Corollary 6.1.7. Every closed oriented hyperbolic manifold M n of dimension
n > 1 satisﬁes the inequality
∥[M] ∥≥v(M)
vn
.
Proof. Let Ωbe the hyperbolic volume form for M, so that
R
M Ω= v(M). If
z = P ziσi is any straight cycle representing [M], then
6.6
v(M) =
Z
M
Ω=
X
zi
Z
∆n σ∗
i Ω≤
X
|zi| vn.
Dividing by vn, we obtain ∥z∥≥v(M)/vn. The inﬁmum over all such z gives 6.1.7
□
A similar proof shows that the norm of element 0̸ = α ∈Hk(M, R) where k̸ = 1
is non-zero. Instead of Ω, use an k-form ω representing some multiple λα such that
ω has Riemannian norm ≤1 at each point of M. (In fact, ω need only satisfy the
inequality ω(V ) ≤1 where V is a simple k-vector of Riemannian norm 1.) Then the
inequality ∥α∥≥λ/vk is obtained.
Intuitively, Gromov’s norm measures the eﬃciency with which multiples of a
homology class can be represented by simplices. A complicated homology class needs
many simplices.
Gromov proved the remarkable theorem that the inequality of 6.1.7 is actually
equality. Instead of proving this, we will take the alternate approach to Gromov’s
theorem developed in [Milnor and Thurston, “Characteristic numbers for three-
manifolds”], of changing the deﬁnition of ∥∥to one which is technically easier to
work with. It can be shown that past and future deﬁnitions are equivalent. However,
we have no further use for the ﬁrst deﬁnition, 6.1.2, so henceforth we shall simply
abandon it.
For any manifold M, let C1(∆k, M) denote the space of maps of ∆k to M, with
the C1 topology.
We deﬁne a new notion of chains, where a k-chain is a Borel
measure µ on C1(∆K, M) with compact support and bounded total variation. [The
total variation of a measure µ is ∥µ∥= sup{
R
f dµ | |f| ≤1}. Alternately, µ can be
decomposed into a positive and negative part, µ = µ+ −µ−where µ+ and µ−are
6.7
126
Thurston — The Geometry and Topology of 3-Manifolds
6.1. GROMOV’S INVARIANT
positive. Then ∥µ∥=
R
dµ+ +
R
dµ−]. Let the group of k-chains be denoted Ck(M).
There is a map ∂: Ck(M) →Ck−1(M), deﬁned in an obvious way. It is not diﬃcult to
prove that the homology obtained by using these chains is the standard homology for
M; see [Milnor and Thurston, “Characteristic numbers for three-manifolds”] for more
details. (Note that integration of a k-form over an element of Ck(M) is deﬁned; this
gives a map from C∗(M) to currents on M. Some condition such as compact support
for µ is necessary; otherwise one would have pathological cycles such as P(1
i )2σi,
where σi wraps ∆1 i times around S1. The measure has total variation P(1
i )2 < ∞,
yet the cycle would seem to represent the inﬁnite multiple P(1
i )[S1] of [S1].)
Definition 6.1.8 (Second deﬁnition). i Let α ∈Hk(M; R), where M is a mani-
fold. Gromov’s norm ∥α∥is deﬁned to be
∥α∥= inf{∥u∥|µ ∈Ck(M) represents α}.
Theorem 6.2 (Gromov). Let M n be any closed oriented hyperbolic manifold.
Then
∥[M] ∥= v(M n)
vn
.
Proof. The proof of corollary 6.1.7 works equally well with the new deﬁnition
as with the old. The point is that the straightening operation is completely uniform,
so it works with measure-cycles. What remains is to prove that ∥[M] ∥≤v(M)/vn,
or in other words, the fundamental cycle of M can be represented eﬃciently by a
cycle using simplices which have (on the average) nearly maximal volume.
6.8
Let σ be any singular k-simplex in Hn.
A chain smearM(σ) ∈Ck(M) can
be constructed, which is a measure supported on all isometric maps of σ into M,
weighted uniformly. With more notation, let h denote Haar measure on the group
of orientation-preserving isometries of Hn, Isom+(Hn). Let h be normalized so that
the measure of the set of isometries taking a point x ∈Hn to a region R ⊂Hn is
the volume of R. Haar measure on Isom+(Hn) is invariant under both right and left
multiplication, so it descends to a measure (also denoted h) on the quotient space
P(M) = π1M\ Isom+(Hn).
There is a map from P(M) to C1(∆k, M), which associates to a coset π1Mϕ the
singular simplex p◦ϕ◦σ, where p : Hn →M is the covering projection. The measure
h pushes forward to give a chain smearM(σ) ∈Ck(M). Since h is invariant on both
sides, smearM(σ) depends only on the isometry class of σ. Smearing extends linearly
to Ck(Hn). Furthermore, smearM ∂c = ∂smearM c.
Let σ now be any straight simplex in Hn, and σ−a reﬂected copy of σ. Then
1
2 smearM(σ −σ−)) is a cycle, since the faces of σ and σ−cancel out in pairs, up to
isometries. We have
∥1
2 smearM (σ −σ−)∥= v(M).
Thurston — The Geometry and Topology of 3-Manifolds
127
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
The homology class of this cycle can be computed by integration of the hyperbolic
form Ωfrom M. The integral over each copy of σ is v(σ), so the total integral is
v(M)v(σ). Thus, the cycle represents
[ 1
2 smear (σ −σ−)] = v(σ)[M]
so that
6.9
∥v(σ)[M] ∥≤v(M).
Dividing by v(σ) and taking the inﬁmum over σ, we obtain 6.2.
□
Corollary 6.2.1. If f : M1 →M2 is any map between closed oriented hyperbolic
n-manifolds, then
v(M1) ≥| deg f|v(M2).
Gromov’s theorem can be generalized to any (G, X)-manifold, where G acts tran-
sitively on X with compact isotropy groups.
To do this, choose an invariant Riemannian metric for X and normalize Haar
measure on G as before. The smearing operation works equally well, so that one has
a chain map
smearM : Ck(X) →Ck(M).
In fact, if N is a second (G, X)-manifold, one has a chain map
smearN,M : Ck(N) →Ck(M),
deﬁned ﬁrst on simplices in N via a lift to X, and then extended linearly to all of
Ck(N). If z is any cycle representing [N], then smearN,M(z) represents
(v(N)/v(M))[M].
This gives the inequality
∥[N] ∥
v(N) ≥∥[M] ∥
v(M) .
Interchanging M and N, we obtain the reverse inequality, so we have proved the
following result:
Theorem 6.2.2. For any pair (G, X), where G acts transitively on X with com-
pact isotropy groups and for any invariant volume form on X, there is a constant C
6.10
such that every closed oriented (G, X)-manifold M satisﬁes
∥[M] ∥= Cv(M),
(where v(M) is the volume of M).
□
128
Thurston — The Geometry and Topology of 3-Manifolds
6.3. GROMOV’S PROOF OF MOSTOW’S THEOREM
This line may be pursued still further. In a hyperbolic manifold a smeared k-cycle
is homologically trivial except in dimension k = 0 or k = n, but this is not generally
true for other (G, X)-manifolds when G does not act transitively on the frame bundle
of X. The invariant cohomology H∗
G(X) is deﬁned to be the cohomology of the cochain
complex of diﬀerential forms on X invariant by G. If α is any invariant cohomology
class for X, it deﬁnes a cohomology class αM on any (G, X)-manifold M. Let PD(γ)
denote the Poincar´e dual of a cohomology class γ.
Theorem 6.2.3. There is a norm ∥∥in H∗
G(X) such that for any closed oriented
(G, X)-manifold M,

PD(αm)∥= v(M)∥α∥.
Proof. It is an exercise to show that the map
smearM,M : H∗(M) →H∗(M)
is a retraction of the homology of M to the Poincar´e dual of the image in M of
H∗
G(X). The rest of the proof is another exercise.
□
In these variations, 6.2.2 and 6.2.3, on Gromov’s theorem, there does not seem
to be any general relation between the proportionality constants and the maximal
6.11
volume of simplices. However, the inequality 6.1.7 readily generalizes to any case
when X possesses and invariant Riemannian metric of non-positive curvature.
6.3. Gromov’s proof of Mostow’s Theorem
Gromov gave a very quick proof of Mostow’s theorem for hyperbolic three-manifolds,
based on 6.2. The proof would work for hyperbolic n-manifolds if it were known that
the regular ideal n-simplex were the unique simplex of maximal volume. The proof
This is now known to
be true.
goes as follows.
Lemma 6.3.1. If M1 and M2 are homotopy equivalent, closed, oriented hyperbolic
manifolds, then v(M1) = v(M2).
Proof. This follows immediately by applying 6.2 to the homotopy equivalence
M1 ↔M2.
□
Let f1 : M1 →M2 be a homotopy equivalence and let ˜f1 : ˜
M1 →˜
M2 be a lift of
f1. From 5.9.5 we know that ˜f1 extends continuously to the sphere Sn−1
∞.
Lemma 6.3.2. If n = 3, ˜f1 takes every 4-tuple of vertices of a positively oriented
regular ideal simplex to the vertices of a positively oriented regular ideal simplex.
Thurston — The Geometry and Topology of 3-Manifolds
129
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
Proof. Suppose the contrary. Then there is a regular ideal simplex σ such that
the volume of the simplex straight( ˜f1σ) spanned by the image of its vertices is v3 −ǫ,
with ǫ > 0. There are neighborhoods of the vertices of σ in the disk such that for any
simplex σ′ with vertices in these neighborhoods, v
straight( ˜f1σ′)

≤v3 −ǫ/2. Then
for every ﬁnite simplex σ′
0 very near to σ, this means that a deﬁnite Haar measure
6.12
of the isometric copies σ′ of σ′
0 near σ′ have v
straight( ˜f1σ′
0)

< v3 −ǫ/2. Such a
simplex σ′
0 can be found with volume arbitrarily near v3. But then the “total volume”
of the cycle z = 1
2 smear(σ′
0 −σ′
0−) strictly exceeds the total volume of straight(f∗z),
contradicting 6.3.1.
□
To complete the proof of Mostow’s theorem in dimension 3, consider any ideal
regular simplex σ together with all images of σ coming from repeated reﬂections in
the faces of σ. The set of vertices of all these images of σ is a dense subset of S2
∞.
Once ˜f1 is known on three of the vertices of σ, it is determined on this dense set of
points by 6.3.2, so ˜f1 must be a fractional linear transformation of S2
∞, conjugating
the action of π1M1 to the action of π1M2. This completes Gromov’s proof of Mostow’s
theorem.
□
In this proof, the fact that f1 is a homotopy equivalence was used to show (a) that
v(M1) = v(M2) and (b) that ˜f1 extends to a map of S2
∞. With more eﬀort, the proof
can be made to work with only assumption (a):
Theorem 6.4 (Strict version of Gromov’s theorem). Let f : M1 →M2 be any map
of degree̸ = 0 between closed oriented hyperbolic three-manifolds such that Gromov’s
inequality 6.2.1 is equality, i.e.,
v(M1) = | deg f| v(M2).
Then f is homotopic to a map which is a local isometry. If | deg f| = 1, f is a
homotopy equivalence and otherwise it is homotopic to a covering map.
Proof. The ﬁrst step in the proof is to show that a lift ˜f of f to the universal
covering spaces extends to S2
∞. Since the information in the hypothesis of 6.4 has
to do with volume, not topology, we will know at ﬁrst only that this extension is a
measurable map of S2
∞. Then, the proof of Section 6.3 will be adapted to the current
situation.
The proof works most smoothly if we have good information about the asymptotic
behavior of volumes of simplices. Let σE be a regular simplex in H3 all of whose edge
lengths are E.
Theorem 6.4.1. The volume of σE diﬀers from the maximal volume v3 by a
quantity which decreases exponentially with E.
130
Thurston — The Geometry and Topology of 3-Manifolds

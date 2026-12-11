---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-096-65-manifolds-with-boundary
section_title: "Manifolds with Boundary"
section_number: 6.5
pages: 148-153
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
Then ∥(M, ∂M)∥0 is the limit of a non-decreasing sequence, so to insure the existence
of the limit we need only ﬁnd an upper bound. This involves a special property of
the torus.
Proposition 6.5.1. There is a constant K such that z is any homologically trivial
cycle in C2(T 2), then z bounds a chain c with ∥c∥≤K∥z∥.
Proof. Triangulate T 2 (say, with two “triangles” and a single vertex). Partition
T 2 into disjoint contractible neighborhoods of the vertices. Consider ﬁrst the case
that no simplices in the support of z have large diameter. Then there is a chain
homotopy of z to its simplicial approximation a(z).
The chain homotopy has a norm which is a bounded multiple of the norm of
z. Since simplicial singular chains form a ﬁnite dimensional vector space, a(z) is
homologous to zero by a homology whose norm is a bounded multiple of the norm
of a(z). This gives the desired result when the simplices of z are not large. In the
general case, pass to a very large cover ˜T 2 of T 2. For any ﬁnite sheeted covering
space p : ˜
M →M there is a canonical chain map, transfer: C∗(M) →C∗( ˜
M). The
transfer of a singular simplex is simply the average of its lifts to ˜
M; this extends in
an obvious way to measures on singular simplices. Clearly p ◦transfer = id, and
∥transfer c∥= ∥c∥. If z is any cycle on T 2, then for a suﬃciently large ﬁnite cover
˜T 2 of T 2, the transfer of z to ˜T 2 = T 2 has no large 2-simplices in its support. Then
transfer z is the boundary of a chain c with ∥c∥≤K∥z∥for some ﬁxed K. The
projection of c back to the base space completes the proof.
□
6.21
We now have upper bounds for ∥[M, ∂M] ∥0. In fact, let z be any cycle repre-
senting [M, ∂M], and let ǫ be any cycle representing [∂M]. By piecing together z
with a homology from ∂z to ǫ given by 6.5.1, we ﬁnd a cycle z′ representing [M, ∂M]
with ∥z′∥≤∥z∥+ K(∥∂z∥+ ∥ǫ∥). Passing to the limit as ∥ǫ∥→0, we ﬁnd that
∥[M, ∂M] ∥≤∥z∥+ K∥∂z∥.
The usefulness of the deﬁnition of ∥[M, ∂M] ∥0 arises from the easy
Thurston — The Geometry and Topology of 3-Manifolds
135
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
Proposition 6.5.2. Let (M, ∂M) be a compact oriented three-manifold, not nec-
essarily connected, with ∂M consisting of tori. Suppose (N, ∂N) is an oriented man-
ifold obtained by gluing together certain pairs of boundary components of M. Then
∥[N, ∂N] ∥0 ≤∥[M, ∂M] ∥0.
Corollary 6.5.3. If (S, ∂S) is any Seifert ﬁber space, then
∥[S, ∂S] ∥0 = ∥[S, ∂S] ∥= 0.
(The case ∂S = φ is included.)
Proof of Corollary. If S is a circle bundle over a connected surface M with
non-empty boundary, then S (or a double cover of it, if the ﬁbers are not oriented) is
M×S1. Since it covers itself non-trivially its norm (in either sense) is 0. If S is a circle
bundle over a closed surface M, it is obtained by identiﬁcation of (M −D2) × S1
with D2 × S1, so its norm is also zero. If S is a Seifert ﬁbration, it is obtained
by identifying solid torus neighborhoods of the singular ﬁbers with the complement
which is a ﬁbration.
□
Proof of 6.5.2. A cycle z representing [M, ∂M] with ∥∂z∥≤ǫ goes over to a
chain on [N, ∂N], which can be corrected to be a cycle z′ with ∥z∥′ ≤∥z∥+ Kǫ.
□
6.22
If M is a complete oriented hyperbolic manifold with ﬁnite total volume, recall
that M is the interior of a compact manifold ¯
M with boundary consisting of tori.
Both ∥[ ¯
M, ∂¯
M] ∥and ∥[ ¯
M, ∂¯
M] ∥0 can be computed in this case:
Lemma 6.5.4 (Relative version of Gromov’s Theorem). If M is a complete ori-
ented hyperbolic three-manifold with ﬁnite volume, then
∥[ ¯
M, ∂¯
M] ∥0 = ∥[ ¯
M, ∂¯
M] ∥= v(M)
v3
.
Proof. Let σ be a 3-simplex whose volume is nearly the maximal value, v3. Then
smearM σ is a measure on singular cycles with non-compact support. Restrict this
measure to simplices not contained in M(0,ǫ], and project to M[ǫ,∞) by a retraction
of M to M[ǫ,∞). Since the volume of M(0,ǫ] is small for small ǫ, this gives a relative
fundamental cycle z′ for
(M[ǫ,∞), ∂M[ǫ,∞)) = ( ¯
M, ∂¯
M)
with ∥z′∥≈v(M)
v3
and with ∥∂z′∥small. This proves that
v(M)
v3
≥∥[ ¯
M, ∂¯
M] ∥0.
136
Thurston — The Geometry and Topology of 3-Manifolds
6.5. MANIFOLDS WITH BOUNDARY
There is an immediate inequality
∥[ ¯
M, ∂¯
M] ∥0 ≥∥[ ¯
M, ∂¯
M] ∥.
To complete the proof, we will show that ∥[ ¯
M, ∂¯
M] ∥≥v(M)/v3. This is done by a
straightening operation, as in 6.1.7. For this, note that if σ is any simplex lying in
6.23
M(0,ǫ], then straight(σ) also lies in M(0,ǫ], since M(0,ǫ] is convex. Hence we obtain a
chain map
straight : C∗(M, M(0,ǫ]) →C∗(M, M(0,ǫ]),
chain homotopic to the identity, and not increasing norms. As in 6.1.7, this gives the
inequality
∥[M, M(0,ǫ]] ∥≥v(M[ǫ,∞))
v3
.
Since for small ǫ there is a chain isomorphism between Ck(M, M(0,ǫ]) and Ck( ¯
M, ∂¯
M)
which is a ∥∥-isometry, this proves 6.5.4.
□
Here is an inequality which enables one to compute Gromov’s invariant for much
more general three-manifolds:
Theorem 6.5.5. Suppose M is a closed oriented three-manifold and H ⊂M is a
three-dimensional submanifold with a complete hyperbolic structure of ﬁnite volume.
Suppose ¯H is embedded in M and that ∂¯H is incompressible. Then
∥[M] ∥≥v(H)
v3
.
Remark. Of course, the hypothesis that ∂¯H is incompressible is necessary; oth-
erwise M might be S3. If H were not hyperbolic, further hypotheses would be needed
to obtain an inequality. Consider, for instance, the product Mg × I where Mg is a
surface of genus g > 1. Then ∥[Mg] ∥= 2 v(Mg)/π = 4 |χ(Mg)|, so
∥[Mg × I, ∂(Mg × I)] ∥≥∥[Mg] ∥≥4 |χ(Mg)|.
On the other hand, one can identify the boundary of this manifold to obtain Mg×S1,
6.24
which has norm 0. The boundary can also be identiﬁed to obtain hyperbolic manifolds
(see §4.6, or § ). Since ﬁnite covers of arbitrarily high degree and with arbitrarily
high norm can also be obtained by gluing the boundary of the same manifold, no
useful inequality is obtained in either direction.
Proof. Since this is a digression, we give only a sketch of a proof.
Thurston — The Geometry and Topology of 3-Manifolds
137
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
□
With 6.5.5 combined with 6.5.2, one can compute Gromov’s invariant for any
manifold which is obtained from Seifert ﬁber spaces and complete hyperbolic mani-
folds of ﬁnite volume by identifying along incompressible tori.
The strict and relative versions of Gromov’s theorems may be combined; here is
the most interesting case:
Theorem 6.5.6. Suppose M1 is a complete hyperbolic manifold of ﬁnite volume
and that M2̸ = M1 is a complete hyperbolic manifold obtained topologically by replac-
ing certain cusps of M1 by solid tori. Then v(M1) > v(M2).
6.25
Proof. No new ideas are needed. Consider some map f : M1 →M2 which
collpases certain components of M1(0,ǫ] to short geodesics in M2. Now apply the proof
of 6.4.
□
6.6. Ordinals
Closed oriented surfaces can be arranged very neatly in a single sequence,
in terms of their Euler characteristic. What happens when we arrange all hyper-
bolic three-manifolds in terms of their volume? From Jørgensen’s theorem, 5.12 it
138
Thurston — The Geometry and Topology of 3-Manifolds
6.6. ORDINALS
follows that the set of volumes is a closed subset of R+. Furthermore, by combining
Jørgensen’s theorem with the relative version of Gromov’s theorem, 6.5.4, we obtain
Corollary 6.6.1. The set of volumes of hyperbolic three-manifolds is well-ordered.
Proof. Let v(M1) ≥v(M2) ≥. . . ≥v(Mk) ≥. . . be any non-ascending sequence
of volumes. By Jørgensen’s theorem, by passage to a subsequence we may assume that
the sequence {Mi} converges geometrically to a manifold M, with v(M) ≤lim v(Mi).
By 6.5.2, eventually ∥[Mi] ∥0 ≤∥[M] ∥0, so 6.5.4 implies that the sequence of volumes
is eventually constant.
□
6.26
Corollary 6.6.2. The volume is a ﬁnite-to-one function of hyperbolic manifolds.
Proof. Use the proof of 6.6.1, but apply the strict inequality 6.5.6 in place of
6.5.2, to show that a convergent sequence of manifolds with non-increasing volume
must be eventually constant.
□
In view of these results, the volumes of complete hyperbolic manifolds are indexed
by countable ordinals. In other words, there is a smallest volume v1, a next smallest
volume v2, and so forth. This sequence v1 < v2 < v3 < · · · < vk < · · · has a limit
point vω, which is the smallest volume of a complete hyperbolic manifold with one
cusp. The next smallest manifold with one cusp has volume v2ω. It is a limit of
manifolds with volumes vω+1, vω+2, . . . , vω+k, . . . . The ﬁrst volume of a manifold
with two cusps is vω2, and so forth. (See the discussion on pp. 5.59–5.60, as well
as Theorem 6.5.6.) The set of all volumes has order type ωω. These volumes are
indexed by the ordinals less than ωω, which are represented by polynomials in ω.
Each volume of a manifold with k cusps is indexed by an ordinal of the form α · ωk,
(where the product α · β is the ordinal corresponding to the order type obtained by
replacing each element of α with a copy of β). There are examples where α is a limit
ordinal. These can be constructed from coverings of link complements. For instance,
the Whitehead link complement has two distinct 2-fold covers; one has two cusps and
the other has three, so the common volume corresponds to an ordinal divisible by
ω3. I do not know any examples of closed manifolds corresponding to limit ordinals.
It would be very interesting if a computer study could determine some of the low
volumes, such as v1, v2, vω, vω2. It seems plausible that some of these might come
from Dehn surgery on the Borromean rings.
There is some constant C such that every manifold with k cusps has volume
≥C ·k. This follows from the analysis in 5.11.2: the number of boundary components
of M[ǫ,∞) is bounded by the number of disjoint ǫ/2 balls which can ﬁt in M. It would
be interesting to calculate or estimate the best constant C.
Thurston — The Geometry and Topology of 3-Manifolds
139
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
Corollary 6.6.3. The set of values of Gromov’s invariant ∥[ ] ∥0 on the class
of connected manifolds obtained from Seifert ﬁber spaces and complete hyperbolic
manifolds of ﬁnite volume by identifying along incompressible tori is a closed well-
ordered subset of R+, with order type ωω.
We shall see later (§ ) that this class contains all Haken manifolds with toral
boundaries.
Proof. Extend the volume function to v(M) = v3 · ∥[M] ∥0 when M is not
hyperbolic. From 6.5.5 and 6.5.2, we know that every value of v is a ﬁnite sum of
volumes of hyperbolic manifolds. Suppose {wi} is a bounded sequence of values of
v. Express each wi as the sum of volumes of hyperbolic pieces of a manifold Mi with
v(M)i = wi. The number of terms is bounded, since there is a lower bound to the
volume of a hyperbolic manifold, so we may pass to an inﬁnite subsequence where
the number of terms in this expression is constant. Since every inﬁnite sequence of

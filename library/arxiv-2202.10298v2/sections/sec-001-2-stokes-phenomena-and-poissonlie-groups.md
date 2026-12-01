---
doc_id: arxiv-2202.10298v2
doc_title: "STOKES PHENOMENA, POISSON–LIE GROUPS AND"
section_id: sec-001-2-stokes-phenomena-and-poissonlie-groups
section_title: "Stokes phenomena and Poisson–Lie groups"
section_number: 2
pages: 7-11
source_pdf: 2202.10298v2.pdf
source_sha256: dca0d4c435cc5baa
toc_source: outline
doc_brief: "STOKES PHENOMENA, POISSON–LIE GROUPS AND — Let g be a complex semisimple Lie algebra, b± ⊂g a pair of opposite Borel subalgebras, and r ∈b−⊗b+ the corresponding solution of the classical Yang–Baxter"
---
2.1. G–valued irregular connections on P1. Let G be an aﬃne algebraic group
deﬁned over C, H ⊂G a maximal torus, and h ⊂g the Lie algebras of H and
G respectively.
Let Φ ⊂h∗be the set of roots of g relative to h, and hreg =
h \ S
α∈Φ Ker α the set of regular elements in h.
Let P be the holomorphically trivial, principal G–bundle on P1, and consider
the meromorphic connection ∇on P given by
∇= d −
 A
z2 + B
z

dz.
(2.1)
where A, B ∈g. We assume henceforth that A ∈hreg. By deﬁnition, the Stokes
rays of ∇are the rays R>0·α(A) ⊂C∗, α ∈Φ, that is the rays through the non–zero
eigenvalues of ad(A). A ray r is called admissible if it is not a Stokes ray.
2.2. Canonical fundamental solutions. To each admissible ray r, and determi-
nation of log z, there is a canonical fundamental solution γr of ∇with prescribed
asymptotics in the open half–plane
Hr =

ueιφ| u ∈r, φ ∈(−π/2, π/2)
	
Speciﬁcally, the following result is proved in [5] for G = GLn(C), in [7] for G reduc-
tive, and in [9] for an arbitrary aﬃne algebraic group.5 Denote by [B] the projection
of B onto h corresponding to the root space decomposition g = h L
α∈Φ gα.
Theorem. Let r = R>0 · eιθ be an admissible ray. Then, there is a unique holo-
morphic function hr : Hr →G such that
(1) hr tends to 1 as z →0 in any closed sector of Hr of the form
| arg(z · e−ιθ)| ≤π
2 −δ,
δ > 0
(2) For any determination of log z with a cut along the ray c, the function
γr = hr · e−A/z · z[B]
where z[B] = exp([B] log z), satisﬁes ∇γr = 0 on Hr \ c.
2.3. Stokes phenomena. For a given determination of log z, with a cut along a
ray c, the canonical solution γr is locally constant with respect to the choice of
r, so long as r does not cross a Stokes ray. More precisely, the following holds.
For any subset Σ ⊂C, let gΣ ⊆g be the direct sum of the eigenspaces of ad(A)
corresponding to the eigenvalues contained in Σ,
gΣ =
M
α∈Φ⊔{0}:
α(A)∈Σ
gα
where g0 = h. Note that [gΣ1, gΣ2] ⊆gΣ1+Σ2. In particular, if Σ is an open convex
cone, gΣ is a nilpotent subalgebra of g.
5We use the formulation of [9], which does not rely on formal power series solutions.
8
V. TOLEDANO LAREDO AND X. XU
Proposition. Let r, r′ be admissible rays such that r̸ = −r′, so that Hr ∩Hr′̸ = ∅,
and denote by Σ(r, r′) ⊂C× the closed convex cone bounded by r and r′. Let
S : Hr ∩Hr′ \ c −→G
be the locally constant function deﬁned by γr = γr′ · S. Then, the following holds.
(1) S takes values in the unipotent elements of G, and log S in the nilpotent
subalgebra gΣ(r,r′).
(2) In particular, if Σ(r, r′) does not contain any Stokes rays, the solutions γr
and γr′ coincide on Hr ∩Hr′ \ c.
Proof. The asymptotic behaviour of γr and γr′ implies that
z[B] · e−A/z · S · eA/z · z−[B] =

γr′ · eA/z · z−[B]−1
· γr · eA/z · z−[B] →1
(2.2)
as z →0 along any ray ρ in Hr ∩Hr′ \ c. By [7, Lemma 6] and [9, Prop. 6.3], the
restriction of S to ρ is unipotent, and log S lies in gHρ.
Up to a permutation, we may assume that the counterclockwise angle from r
to r′ is less than π, so that Hr ∩Hr′ is the open convex cone bound by the rays
r′e−iπ/2 and reiπ/2.
If the cut c is not contained in Hr ∩Hr′, S takes a single value.
Since the
intersection of the half–planes Hρ as ρ varies in Hr ∩Hr′ is the closed convex cone
bounded by r and r′, it follows that log S ∈gΣ(r,r′).
If, on the other hand, c disconnects Hr ∩Hr′ into two open cones Σ<, Σ>, listed
in counterclockwise order, then γr = γr′ ·S≶on Σ≶, for some S≶∈G. The previous
argument then shows that S≶are unipotent, and that
log S< ∈gΣ(e−ιπ/2c,r′)
and
log S> ∈gΣ(r,eιπ/2c)
Analytic continuation across c implies that S> = e2πι[B] · S< · e−2πι[B]. Since any
gΣ is stable under Ad(e2πι[B]), this implies that
log S≶∈gΣ(e−ιπ/2c,r′) ∩gΣ(r,eιπ/2c) = gΣ(r,r′)
□
2.4. Stokes data. For any two rays r, r′, let ∢(r, r′) ⊂C× be the (not necessarily
convex) closed sector swept by eιθ · r, as θ ranges from 0 to the positive angle
between r and r′. If r, r′ are admissible, and diﬀerent from the log cut c, deﬁne an
element Sr′r ∈G by the identity
g
γr|r

r′ = γr′|r′ · Sr′,r · e2πι[B]ǫc
r′r
where the left–hand side is the counterclockwise analytic continuation to r′ of the
restriction of γr to r, and ǫc
r′r is 1 if c lies in ∢(r, r′), and 0 otherwise.
Proposition. The following holds
(1) If the positive angle formed by r and r′ is at most π, Sr′r is unipotent, and
its logarithm lies in the nilpotent subalgebra g∢(r,r′).
(2) If the admissible ray r′̸ = c lies in ∢(r, r′′), the following factorisation holds
Sr′′r = Sr′′r′ · e2πι[B]ǫc
r′′r′ · Sr′r · e−2πι[B]ǫc
r′′r′
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
9
Proof. (1) Let ℓbe a ray in Hr ∩Hr′ \ c. Then
g
γr|r

ℓ= γr|ℓ· e2πι[B]·ǫc
ℓr
and
]
γr′|ℓ

r′ = γr′|r′ · e2πι[B]·ǫc
r′ℓ
By Proposition 2.3, γr|ℓ= γr′|ℓ· S, where S ∈G is a unipotent element whose log
lies in gΣ(r,r′). Computing analytic continuation in stages yields
g
γr|r

r′ = ^
g
γr|r

ℓ

r′
= g
γr|ℓ

r′ · e2πι[B]·ǫc
ℓr
= ]
γr′|ℓ

r′ · S · e2πι[B]·ǫc
ℓr = γr′|r′ · e2πι[B]·ǫc
r′ℓ· S · e2πι[B]·ǫc
ℓr
= γr′|r′ · Ad(e2πι[B]·ǫc
r′ℓ)(S) · e2πι[B]·ǫc
r′r
so that Sr′r = Ad(e2πι[B]·ǫc
r′ℓ)(S).
(2) Computing analytic continuation from r to r′′ in stages yields
g
γr|r

r′′ = ^
g
γr|r

r′

r′′
= ^
γr′|r′

r′′ · Sr′r · e2πι[B]ǫc
r′r
= γr′′|r′′ · Sr′′r′ · e2πι[B]ǫc
r′′r′ · Sr′r · e2πι[B]ǫc
r′r
Since the result is also equal to γr′′|r′′ · Sr′′r · e2πι[B]ǫc
r′′r, the result follows.
□
2.5. Stokes factors. Given a Stokes ray ℓ, the Stokes factor Sℓis the unipotent
element of G deﬁned by Sℓ= Sr′r, where r, r′̸ = c are admissible rays such that
∢(r, r′) contains no other Stokes rays than ℓ, and does not contain the cut c if the
latter is diﬀerent from ℓ. By Proposition 2.4, the deﬁnition of Sℓis independent of
the choice of r, r′. The following is a direct consequence of Proposition 2.4.
Proposition. The following holds
(1) If c does not lie in ∢(r, r′), then
Sr′r =
↷
Y
ℓSℓ
where ℓranges over the Stokes rays contained in ∢(r, r′), and Sℓis placed
to the left of Sℓ′ if ℓis contained in ∢(ℓ′, r′).
(2) If c lies in ∢(r, r′), then
Sr′r =
↷
Y
ℓSℓ· e2πι[B]·
↷
Y
ℓSℓ· e−2πι[B]
where the leftmost product ranges over the Stokes rays contained in ∢(c, r′),
and the rightmost one over those contained in ∢(r, c) except for c is the
latter is a Stokes ray.
2.6. Stokes matrices. Let r be a ray such that both ±r are admissible, and
distinct from the log cut c. Assume further that c lies in the cone ∢(−r, r).
By
deﬁnition, the Stokes matrices Sr
± are the unipotent elements of G deﬁned by
Sr
+ = S−r r
and
Sr
−= Sr −r
The pair (A, r) determines a partition Φ = Φ+ ⊔Φ−of the root system given by
Φ± = {α ∈Φ| α(A) ∈∢(±r, ∓r)}. By Proposition 2.4, the Stokes matrices Sr
+, Sr
−
lie in N+, N−respectively, where N± = N±(A, r) ⊂G is the unipotent subgroup
with Lie algebra n± = L
α∈Φ± gα. Moreover, if A is ﬁxed, the Stokes matrices Sr
±
10
V. TOLEDANO LAREDO AND X. XU
(and the subgroups N±) are locally constant in r, so long as ±r do not cross a
Stokes ray or c.
2.7. Connection matrix. Recall that the connection ∇is said to be non–resonant
at z = ∞if none of the eigenvalues of ad(B) are positive integers. The following is
well–know (see, e.g., [30] for G = GLn(C)).
Lemma. If ∇is non–resonant, there is a unique holomorphic function g∞: P1 \
{0} →G such that g∞(∞) = 1 and, for any determination of log z, the function
γ∞= g∞· zB is a solution of ∇γ∞= 0.
Fix a log cut c and, for any admissible ray r distinct from c, deﬁne the connection
matrix Cr ∈G by
γ∞= γr · Cr
where the identity is understood to hold on r. By Proposition 2.3, Cr is locally
constant with respect to r, so long as r does not cross a Stokes ray or c.
2.8. Monodromy relation. The connection matrix Cr is related to the Stokes
matrices Sr
± by the following monodromy relation.
Proposition. The following holds
Cr · e2πιB · C−1
r
= Sr
−· e2πι[B] · Sr
+
Proof. By deﬁnition of Sr
±, the monodromy of γr around a positive loop p0 around
0 based at a point z0 ∈r is the right–hand side of the stated identity. On the other
hand, the monodromy of γ∞around p0 is e2πιB. Since γr = γ∞· C−1
r , the former
monodromy is conjugate to the latter by Cr.
□
2.9. The Stokes map. Let N± ⊂G be the unipotent subgroups corresponding to
(A, r), and B± = H⋉N± ⊂G the solvable subgroups with Lie algebras b± = h⋉n±.
Consider the ﬁbred product
B+ ×H B−= {(b+, b−) ∈B+ × B−| π+(b+)π−(b−) = 1}
where π± : B± →H are the quotient maps. Following [7], we deﬁne the Stokes
map to be the analytic map Sr : g −→B+ ×H B−given by
B −→

(Sr
+)−1 · e−ιπ[B], Sr
−· eιπ[B]
Note that B−×H B+ maps to G via the map β : (b+, b−) →b+ · b−1
−. Moreover,
by Proposition 2.8, the composition β ◦Sr is the map g →G given by
B −→(Sr
+)−1 · e−2πι[B] · (Sr
−)−1 = Cr · e−2πιB · C−1
r
2.10. Linearisation of G∗. Assume now that G is reductive, and ﬁx a symmetric,
non–degenerate, invariant bilinear form (·, ·) on g.
The pair of opposite Borel
subalgebras b± of g then gives rise to a solution r ∈b−⊗b+ of the classical Yang–
Baxter equations given by
r = xi ⊗xi + 1
2ta ⊗ta
(2.3)
where {xi}, {xi} are bases of n−, n+ respectively which are dual with respect to
(·, ·), and {ta}, {ta} are dual bases of h.
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
11
The element r gives g the structure of a quasitriangular Lie bialgebra, with
cobracket δ : g →g ∧g given by δ(x) = [x ⊗1 + 1 ⊗x, r]. The dual Lie bialgebra
(g∗, δt, [·, ·]t) may be identiﬁed, as a Lie algebra, with
b+ ×h b−= {(X+, X−) ∈b+ ⊕b−|π+(X+) + π−(X−) = 0}
where π± : b± →h is the quotient map. This endows G∗= B+ ×H B−with the
structure of a Poisson–Lie group, which is dual to G.
Endow now g∗with its standard Kirillov–Kostant–Souriau Poisson structure
given by
{f, g}(x) = ⟨[dxf, dxg], x⟩
where dxh ∈T ∗
xg∗= g is the diﬀerential of h at x, and [·, ·] is the Lie bracket on g.
Let ν : g∗→g be the identiﬁcation induced by the bilinear form (·, ·), and set
ν∨= −1/(2πι)ν. The following remarkable result is due to Boalch [6, 7].
Theorem. The map S ◦ν∨: g∗→G∗is a Poisson map, and generically a local
analytic diﬀeomorphism.
In particular, S ◦ν∨gives a linearisation of the Poisson–Lie structure on G∗. We
shall give an alternative proof of the fact that S ◦ν∨: g∗→G∗is a Poisson map
in Section 8.

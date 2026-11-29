---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-014-41-sasakian-manifolds-and-harmonic-theory
section_title: "Sasakian Manifolds and Harmonic Theory"
section_number: 4.1
pages: 23-24
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
We start by recalling some old results about harmonic forms on Sasakian manifolds
due to Tachibana [Tach]. Let (S, g) be a compact Sasakian manifold of dimension 2m + 1
with Sasakian structure {ξ, η, Φ} and let Ωp(S) be the space of smooth p-forms on S.
Furthermore, let Hp(S) = {u ∈Ωp(S) : du = 0 = d ∗u} denote the ﬁnite-dimensional
space of harmonic p-forms. By Hodge theory any harmonic form u is necessarily invariant
under the isometry group I(S, g) The tensor Φ extends to an endomorphism of Ωp(S) by
setting
4.1.1
(Φu)(X1, X2, . . ., Xp) =
p
X
i=1
u(X1, . . ., ΦXi, . . ., Xp).
With this notation we have [Tach]
Theorem 4.1.2: Let u ∈Hp(S), p ≤m. Then ξ⌊u = 0, and Φ(u) ∈Hp(S).
23
Proof: The ﬁrst statement is easy to prove in the case p = 1. Indeed, let u = α + fη
be a closed invariant 1-form, where α(ξ) = 0, and f is a function. The vanishing of the
Lie derivative of u along ξ implies that 0 = d(ξ⌊u) = df, so that f is a constant and
0 = dα + fdη. Then
0 =
Z
S
d(α ∧(dη)m−1 ∧η) = −
Z
S
f(dη)m ∧η.
Since (dη)m ∧η is a non-zero multiple of the volume form of S, we obtain f = 0 and
ξ⌊u = 0. The general case of the original proof uses an explicit computation in local
coordinates and we omit it here. The second statement follows immediately from 4.1.1
and the fact that Φ preserves horizontal subspaces.
Let us deﬁne the following I : Hp(S) →Hp(S) endomorphism for p ≤m:
4.1.3
(Iu)(X1, . . ., Xp) = u(ΦX1, . . ., ΦXp)
The basic identity 1.1.8(i) together with Theorem 4.1.2 shows that Iu is a linear combina-
tion of (Φ)ku for 0 ≤k ≤p. Thus I also maps Hp(S) into itself. The following proposition
is now a simple consequence of the deﬁnition 4.1.3 and Theorem 4.1.2 [Bl, Bl-Go]:
Proposition 4.1.4: Let I : Hp(S) →Hp(S) and p ≤m. Then I ◦I = (−1)p. In
particular, when p is odd, I deﬁnes an almost complex structure on the vector space
Hp(S).
Corollary 4.1.5: Let (S, g) be a compact Sasakian manifold of dimension 2m+1. Then
the Betti numbers bp for p odd and p ≤m are even.
In the case of compact Sasakian-Einstein manifolds this and the fact that the funda-
mental group is ﬁnite are the only known general topological restrictions on S. Under some
additional curvature conditions we can get further restrictions. For example, it is known
[Bl] that a compact simply-connected Sasakian manifold of positive sectional curvature is
isometric to a sphere. For other similar results see [Bl, Go] and references therein.

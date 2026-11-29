---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-026-72-equivalence-problem-and-admissibility
section_title: "Equivalence Problem and Admissibility"
section_number: 7.2
pages: 38-39
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
Before we show how these properties of the matrix Ωimpact on the geometry of the
quotient S(Ω) we need to discuss the notion of the equivalence of T k-actions on S4n+3
and obtain a normal form for admissible weight matrices. We are free to change bases
of the Lie algebra tk. This can be done by the group of unimodular matrices GL(k, Z).
Moreover, if we ﬁx a maximal torus T n+1 of Sp(n + 1), its normalizer, the Weyl group
W(Sp(n + 1)) ≃Σn+1 >⊳(Z2)n+1, preserves the 3-Sasakian structure on S4n+3 and inter-
twines the T k actions. Thus, there is an induced action of GL(k, Z) × W(Sp(n + 1)) on
38
the set of weight matrices Mk,n+1(Z). The group GL(k, Z) acts on Mk,n+1(Z) by matrix
multiplication from the left, and the Weyl group W(Sp(n + 1)) acts by permutation and
overall sign changes of the columns. Actually we want a slightly stronger notion of equiv-
alence than that described above. If the ith row of Ωhas a gcd di greater than one, then
by reparameterizing the one-parameter subgroup τ ′
i = τ di
i
we obtain τ aj
α
i
= (τ ′
i)bi
α, where
gcd{bi
α}α = 1. So the action obtained by using the matrix whose ith row is divided by its
gcd di is the same as the original action. The integers di all divide the kth determinantal
divisor g. We say that a non-degenerate matrix Ωis in reduced form (or simply reduced) if
g = 1. The following easy lemma says that among non-degenerate matrices it is suﬃcient
to consider matrices in a reduced form.
Lemma 7.2.1: Every non-degenerate weight matrix Ωis equivalent to a matrix in a reduced
form.
Henceforth, we shall only consider matrices in a reduced form.
Definition 7.2.2: Let Ak,n+1(Z) ⊂Mk,n+1(Z) denote the subset of reduced admissible
matrices. This subset is invariant under the action of GL(k, Z) × W(Sp(n + 1)), so the
set Ak,n+1(Z)/GL(k, Z) × W(Sp(n + 1)) of equivalence classes [Ω] is well deﬁned. We let
Ek,n+1(Z) ⊂Ak,n+1(Z) denote a fundamental domain for the action.
Our interest in Ak,n+1(Z) is the following:
Theorem 7.2.3: Let S(Ω) be the quotient space of deﬁnition 7.1.6. Then
(i) if Ωis non-degenerate, S(Ω) is an orbifold.
(ii) If Ωis degenerate, then either S(Ω) is a singular stratiﬁed space which is not an
orbifold or it is an orbifold obtained by reduction of a lower dimensional sphere
S4n−4r−1 by a torus T k−r(Ω′) or a ﬁnite quotient of such, where 1 ≤r ≤k and Ω′ is
non-degenerate. (When r = k the quotient is the sphere S4n−4k−1).
(iii) Assuming that Ωis non-degenerate S(Ω) is a smooth manifold if and only if Ωis
admissible.
One can easily see that the non-degeneracy of Ωis not necessary for the quotient
space S(Ω) to be smooth or a compact orbifold (see Example 6.3.3(iv)). However, Theorem
7.2.5(ii) shows that then we can reformulate the whole problem in terms of another quotient
and a new non-degenerate weight matrix Ω′ and can be found in [B-G-M 7]. Theorem
7.2.5(iii) shows then the importance of admissible matrices in the construction and it
easily follows from the fact that non-degeneracy implies that at most n −k quaternionic
coordinates uj can simultaneously vanish on N(Ω) [B-G-M-R 1].
Remark 7.2.4: Our discussion shows clearly that, if Ω, Ω′ ∈Ak,n+1(Z) such that [Ω] = [Ω′]
then the quotients S(Ω) ≃S(Ω′) are equivalent as 3-Sasakian manifolds. We believe that
the converse of this is also true, though we will establish it later only in certain cases.

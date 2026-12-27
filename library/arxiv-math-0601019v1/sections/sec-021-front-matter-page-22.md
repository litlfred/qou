---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-021-front-matter-page-22
section_title: "Front matter (page 22)"
section_number: null
pages: 22-22
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
22 ALEXEI BORODIN
Lemma 2.11. (i) det(1 +L(m)) = zmt− m2
2
(
1 + O(1)
)
where O(1) stands for an
element of Ahol(1).
(ii) All matrix elements of (1 +L(m))−1 belong to Ahol. Consequently, for any
X ⊂ X(m) we have detL(m)
X / det(1 +L(m)) ∈ Ahol.
Proof. (i) Since det(1 + L(m)) = ∑
X⊂X(m) detL(m)
X , we need to see which minors
detL(m)
X yield terms of the lowest possible degree. Since
(L[k])xy ∈ Ahol(|x −y|) and ( L[k])xx = 1 + O(1), k = 1,...,N,
it is immediate that the only lowest degree term comes from det L(m)
X with
X =
{
−m + 1
2,..., − 1
2
}
⊔ · · · ⊔
{
−m + 1
2,..., − 1
2
}
(N + 1 copies of the same set of negative elements in Z′(m)), and it is equal to
zmt− m2
2 (recall that z does not contribute to the degree count).
(ii) Matrix elements of (1 + L(m))−1 are ratios of the linear combinations of
minors of L(m) and det(1 + L(m)). Since all minors of L(m) lie in t− m2
2 · Ahol, by
(i) we see that the matrix elements belong to Ahol.
As for the ratios det LX/ det(1+L(m)), observe that they are linear combinations
of ratios of the form det(1 + L(m))X/ det(1 +L(m)) which coincide, up to a sign,
with minors of the inverse matrix (1 + L(m))−1. □
We are now in a position to prove that L(m)-ensembles on X(m) approximate the
shift-mixed periodic Schur process on X as m becomes large.
Proposition 2.12. The values of the correlation functions of the L(m)-ensembles
restricted to the last N copies of Z′(m) in X(m) = Z′(m) ⊔ · · · ⊔Z′(m) converge, as
m → ∞, to those of the dynamical correlation functions of the shif t-mixed periodic
Schur process in the topology of A.
Proof. In order to prove this statement we will construct an injective map that
associates to any point conﬁguration X ⊂ X(m) of nonzero weight in the L(m)-
ensemble a sequence of partitions ( λ(1),...,λ (N )) and an integer S so that:
• The intersection of the point conﬁguration
{
S +λ(1)
i −i + 1
2
}
i≥1 ⊔ · · · ⊔
{
S +λ(N )
i −i + 1
2
}
i≥1
with Z′(m) ⊔ · · · ⊔Z′(m) coincides with the restriction of X to the last N copies of
Z′(m) in X(m).
• The weight of X in the L(m)-ensemble and the weight of ( λ,S ) in the shift-
mixed periodic Schur process are obtained from each other by multip lication by a
constant of the form Cm = 1 + O(1) and by addition of an element of a high enough
degree:
detL(m)
X
det(1 +L(m)
X )
=Cm ·zSt
S2
2
∑
µ
W(λ,µ ) + O(d(m)),
where d(m) does not depend on X and d(m) → ∞ as m → ∞.10
10W e should have used Cm/ (θ3(z; t)Z(N, t, a, b )) instead of Cm thus taking into account the
partition function. However, this is equivalent because θ3(z; t)Z(N, t, a, b ) and 1/ (θ3(z; t)Z(N, t, a, b ))
are both of the form 1 + O(1).

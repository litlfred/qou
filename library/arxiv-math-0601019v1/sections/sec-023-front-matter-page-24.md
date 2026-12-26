---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-023-front-matter-page-24
section_title: "Front matter (page 24)"
section_number: null
pages: 24-24
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
24 ALEXEI BORODIN
where we used the deﬁnition of S =l−m and the fact thatℓ(λ(N )) ≤l.11 Evaluating
the minors of L[τ ] by Lemma 2.9 (which is applicable because ℓ(λ(τ )) ≤l) we obtain
det
[
(L[1])x(1)
i ,x(0)
j
]l
i,j=1 · · · det
[
(L[N ])x(N )
i ,x(N −1)
j
]l
i,j=1 = const
×

∑
µ(1)
sλ(0)/µ(1)(a[1])sλ(1)/µ(1) (b[1]) + O
(
2l −ℓ(λ(0)) −ℓ(λ(1)) + 2
)


×

∑
µ(2)
sλ(1)/µ(2) (a[2])sλ(2)/µ(2) (b[2]) + O
(
2l −ℓ(λ(1)) −ℓ(λ(2)) + 2
)

 · · ·
×

∑
µ(N )
sλ(N −1)/µ(N ) (a[N ])sλ(N )/µ(N ) (b[N ]) + O
(
2l −ℓ(λ(N−1)) −ℓ(λ(N )) + 2
)


with const = 1 + O(1). To conclude the proof we need to show that all the re-
mainders O( · ) in the expression above can be removed by adding the correction o f
degree uniformly going to inﬁnity as m → ∞.
Observe that the degree of the factor t
S2
2 +|λ(N )| is bounded if and only if |S| =
|l −m| and |λ(N )| are bounded. Then in the last factor in the product above the
term O
(
2l −ℓ(λ(N−1)) −ℓ(λ(N )) + 2
)
has degree going to inﬁnity with m (because
l −ℓ(λ(N )) ≥m −S − |λ(N )|), so if we want the weight of X or the weight of ( λ,S )
to be of bounded degree, the degree of the sum over µ(N ) has to be bounded. Since
deg
∑
µ
sλ/µ(a)sν/µ (b) ≥
⏐⏐|λ| − |ν|
⏐⏐,
this means that |λ(N−1)| has to be bounded. Repeating the argument with the
second to last factor we conclude that |λ(N−2)| is bounded, and so on.
The ﬁnal conclusion is that for the corresponding X and (λ,S ) such that the
minimum of the degrees of their weights is bounded, we must have |l −m| and
|λ(τ )|, τ = 1,...,N , bounded. But then all O( · )’s in the product above have
degrees uniformly going to inﬁnity as m → ∞ , and thus the diﬀerence of the
weights of X and (λ,S ) has degree uniformly going to inﬁnity as m → ∞ . The
proof of Proposition 2.12 is complete. □
Let us now conclude the proof of Theorem 2.2. From the determinan tal formula
for the correlation functions of general L-ensembles, see the beginning of the proof,
we know that the correlation functions of the L(m)-ensembles are given by minors
of the matrices L(m)(1 +L(m))−1. The last step of the proof is to show that matrix
elements of these matrices converge to those of the kernel K in the topology of A.
The deﬁnitions of matrices L[σ] and K[σ,τ ] imply that
deg(L[σ])xy ≥ |x −y|, (K[σ,τ ])xy ≥ |x −y|, x,y ∈ Z′,
for any σ and τ . Hence, from Lemma 2.10(ii) we obtain ( x,y ∈ Z′(m))
(
L(m)[σ + 1]K (m)
± [σ,τ ]
)
xy = (K (m)
± [σ + 1,τ ])xy
+ O
(
min{m + 1
2 −x, x−m − 1
2 } + min{m + 1
2 −y, y−m − 1
2 }
)
.
11This is the computation mentioned in Remark 2.7 above.

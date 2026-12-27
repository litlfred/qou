---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-033-front-matter-page-34
section_title: "Front matter (page 34)"
section_number: null
pages: 34-34
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
34 ALEXEI BORODIN
and the formula for the partition function from Proposition 1.1.
Theorem 3.1(ii) yields the following limit result for the local correlation f unctions
of this measure: If x1(t),...,x n(t) ∈ Z′ are such that
lim
t→1
(
lnt−1 ·xi(t)
)
=γ, i = 1,...,n,
and the pairwise distances xi −xj do not depend on t, then
lim
t→1
Prob
{
{x1(t),...,x n(t)} ⊂ {λi −i + 1
2 }i≥1
}
= det[K(γ)(xi −xj)]n
i,j=1,
where
K(γ)(d) = 1
2πi
∮
|ζ=1|
1
1 +eγ−2ϑℜζ
dζ
ζd+1 .
The formula for the limit correlation functions for µ is exactly the same.
In the limitϑ → 0 the measure onλ’s approaches the uniform measure Prob{λ} =
const ·t|λ| on partitions, and, correspondingly, K(γ)(d) →δ0d · (1 +eγ)−1, cf. Com-
ment 4 to Theorem 3.1.
As ϑ → ∞, the measure on λ’s looks more like the poissonized Plancherel mea-
sure on partitions with weights of the form Prob {λ} ∼ dim2λ · const|λ|/|λ|!2, be-
cause as c2 =ϑ−2 → 0, the partition µ tends to be small. When γ is of the same
order as ϑ, the local correlation kernel converges to the discrete sine kern el,
lim
ϑ→∞
γ/ϑ→Θ
K(γ)(d) = 1
2πi
∮
|ζ=1|
12|ℜζ|>Θ dζ
ζd+1 =



0, Θ ≥ 2,
sin
(
arccos(Θ/2) ·d
)
πd , |Θ |< 2,
δ0d, Θ ≤ −2,
which is exactly the bulk scaling limit of the correlation kernel of the po issonized
Plancherel measure with large poissonization parameter, cf. [BOO, Theorem 3].
4. Extensions of the discrete sine kernel
The goal of this section is to construct an inﬁnite-dimensional family of determi-
nantal point processes on Z×Z such that the restrictions of their correlation kernels
to copies of Z obtained by ﬁxing the ﬁrst coordinate coincide with the discrete sine
kernel.
Two such extensions of the discrete sine kernel have been constr ucted previously:
in [OR1] a kernel called the incomplete beta kernel was obtained in the bulk limit
of the large uniformly distributed plane partitions, and in [BO2] anoth er extension
was obtained in the bulk limit of the Markov chains on partitions preser ving the
Plancherel measure (equivalently, in the bulk of the multi-layer polyn uclear growth
process with droplet initial conditions). Both these extensions are included in the
family that will be constructed below.
We start with some necessary generalities.
Set X = Z × Z and let 2 X be the set of all subsets of X. The ﬁrst coordinate of
points in X will be viewed as “time” while the second coordinate will be viewed as
“space”. Pick any exhaustion of X by a sequence of increasing ﬁnite sets:
B1 ⊂ B 2 ⊂ B 3 ⊂ · · · ⊂ X, |Bn|< ∞,
⋃
n≥1
Bn = X.

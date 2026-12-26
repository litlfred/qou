---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-004-front-matter-page-5
section_title: "Front matter (page 5)"
section_number: null
pages: 5-5
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 5
[BR] for other proofs. Note that the argument presented in this p aper provides an
independent proof of this result.
Let us point out that Theorem A is not particularly trivial even in the s implest
case of the uniform measure on partitions, which arises when all spe cializationsa[k]
andb[k] are trivial. Then one readily sees that oﬀ-diagonal values of the co rrelation
kernel vanish, and the statement reduces to the fact that the s hift-mixed version of
the uniform measure on partitions is equivalent to the product of co untably many
independent Bernoulli measures, see Corollary 2.6 below. The autho r was not able
to locate this fact in the literature, although certain formulas equiv alent to it can
be found in [O1].
The correlation functions of the initial periodic Schur process are not determi-
nantal. Nevertheless, they possess a nice multivariate integral re presentation given
in Corollary 2.8 below, apart from the fact that they can be extract ed from the
formula of Theorem A by taking the constant term in z as mentioned above.
The proof of Theorem A that we present in this paper is a veriﬁcation rather than
a derivation of the formula for the correlation functions. The initial proof involved
the formalism of the Fock space and was similar in spirit to the derivatio ns given
in [O1] and [OR1]. However, we decided to leave it out of this paper beca use of its
length and certain technical diﬃculties in justiﬁcation of formal man ipulations with
operators in Fock spaces. As a matter of fact, our initial inspiratio n came from the
work [Ts], where the universal characters – analogs of the Schur symmetric func-
tions for nonpolynomial representations of the unitary groups – w ere represented
as matrix elements of certain operators in Fock spaces. We hope to return to the
Fock space formalism in a subsequent publication.
Our second result describes the “bulk limit” of the correlation funct ions of the
periodic Schur process and its shift-mixed version as t → 1 and the period N , as
well as the specializations a[k] and b[k], remain ﬁxed.
Theorem B. Assume that z /∈ R≤0; am[k],bm[k] = O(Rm) as m → ∞ for some
0<R< 1 and all k = 1,...,N ; and
Am :=
N∑
k=1
am[k] =
N∑
k=1
bm[k] =: Bm, m = 1, 2,... .
Then as t → 1, the correlation functions of the periodic Schur process an d its shift-
mixed version have a limit in the following sense: Choose x1(t),...,x n(t) ∈ Z′ such
that | lnt|·xk(t) →γ for all k = 1,...,n and some γ ∈ R, and all pairwise distances
xi −xj are independent of t. Then for any 1 ≤τ1,...,τ n ≤N
lim
t→1
ρshift
n (τ1,x 1(t);...,τ n,xn(t)) = det
[
K(z,γ )
τi,τj (xi −xj)
]n
i,j=1,
lim
t→1
ρn(τ1,x 1(t);...,τ n,xn(t)) = det
[
K(1,γ)
τi,τj (xi −xj)
]n
i,j=1,
where the limit correlation kernel has the form
K(z,γ )
σ,τ (d) =



1
2πi
∮
|ζ=1|
exp
(
−∑
m≥1
∑ τ
k=σ+1(am[k]ζ−m+bm[k]ζm)
)
1+z−1 exp
(
γ−∑
m≥1(Amζ−m+Bmζm)
) dζ
ζd+1, σ ≤τ,
− 1
2πi
∮
|ζ|=1
exp
(∑
m≥1
∑ σ
k=τ +1(am[k]ζ−m+bm[k]ζm)
)
1+z exp
(
−γ+∑
m≥1(Amζ−m+Bmζm)
) dζ
ζd+1, σ>τ.

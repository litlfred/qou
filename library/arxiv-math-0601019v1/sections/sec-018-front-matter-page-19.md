---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-018-front-matter-page-19
section_title: "Front matter (page 19)"
section_number: null
pages: 19-19
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 19
where K =L(1 +L)−1.
Proofs of this statement can be found in [Macc, DVJ, BR]. Measures of the form
above are often called L-ensembles.
Interesting examples of L-ensembles usually involve an inﬁnite set X, and thus
the above linear algebraic statement needs to be adjusted to the s peciﬁc situation
at hand. Our case is of the same nature.
Let us take X = Z′ ⊔ · · · ⊔ Z′ (total of N + 1 copies) and consider the matrix L
which has the following block form corresponding to this splitting of X:
L =


0 0 0 ... 0 Q
−L[1] 0 0 ... 0 0
0 −L[2] 0 ... 0 0
... ... ... ... ... ...
0 0 0 ... −L[N ] 0

.
The Z′ × Z′ matrices L1,...,L N are Toeplitz and their matrix elements are given
by
(L[k])xy = coeﬃcient of ζx−y in exp
∑
n≥1
(
an[k]ζ−n +bn[k]ζn
)
,
while the matrix Q is diagonal: Qxy =ztxδxy.
As the algebra A we choose the algebra of formal series in Λ ⊗(2N )[t±1] which have
at most a ﬁnite order pole at t = 0 (in other words, the degrees of t entering any
element of A must be bounded from below). We will also be using the subalgebra
Ahol of A which consists of series holomorphic at t = 0 (i.e., the series which do not
contain negative powers of t). The algebra Ahol has a natural Z+-ﬁltration induced
by the degrees of symmetric functions and polynomials in t. We will denote its
ﬁltered components by Ahol(d), d ≥ 0. That is, Ahol(d) consists of series whose
terms are of degree at least d. The algebra A also has a natural topology: Two
series are close if their diﬀerence is in Ahol(d) for d large enough. With respect to
this topology the algebra A is complete.
Recall also that the parameter z enteringQ is considered numeric, which means
that it does not contribute to the degree count.
The connection between the matrix L above and the periodic Schur process is
explained by the following statement.
Lemma 2.9. For any partitions λ and ν, an integer l ≥ max{ℓ(λ),ℓ (ν)}, and any
k ∈ {1,...,N } we have
det
[
(L[k])νi−i,λj−j
]l
i,j=1
=H(a[k];b[k])
∑
µ∈Y
sλ/µ(a[k])sν/µ (b[k]) + O
(
2l −ℓ(λ) −ℓ(ν) + 2
)
,
where we use the notation O(d) for elements of Ahol(d).
Proof. To simplify the notation we will omit the index “[ k]” in the formulas below.
By [Macd, Ex. I.5.26] we have
H(a;b)
∑
µ
sλ/µ(a)sν/µ (b) =
∑
ρ
sρ/λ(b)sρ/ν (a).

---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-017-front-matter-page-18
section_title: "Front matter (page 18)"
section_number: null
pages: 18-18
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
18 ALEXEI BORODIN
where the integration variables ζi and ηi range over circles |ζi| =αi, |ηi| =βi such
that
α1 > 1
β1
>α 2> 1
β2
> · · ·>α n> 1
βn
and all the radii αi and βi are close enough to 1.
Proof. We start with the interpretation of Theorem 2.2 given in Remark 2.4 an d
note that
− θ3(zζη ;t)
θ3(z;t)θ3(−ζηt− 1
2 ;t)
= θ1(−z
√
tζη ;t)
θ1(−z
√
t;t)θ1(ζη ;t) = θ1(ˆzζη ;t)
θ1(ˆz;t)θ1(ζη ;t),
where we used the notation ˆz = −z
√
t. The following Cauchy-type determinantal
formula is due to Frobenius, see [R, Lemma 4.3], [F]:
det
[ θ1(ˆzζiηj;t)
θ1(ˆz;t)θ1(ζiηj;t)
]n
i,j=1
= θ1(ˆz∏ n
i=1ζiηi;t)
θ1(ˆz;t)
∏
1≤i<j≤nθ1(ζi/ζj;t)θ1(ηi/ηj;t)∏ n
i,j=1θ1(ζiηj;t) .
Since
θ1(ˆz∏ n
i=1ζiηi;t)
θ1(ˆz;t) = θ3(z∏ n
i=1ζiηi;t)
θ3(z;t)√ζ1η1...ζ nηn
,
and the constant term in z of θ3(z∏ n
i=1ζiηi;t) is equal to 1, the application of
Proposition 2.1 concludes the proof. □
Note that Corollary 2.8 implies the generating series of the density fu nction of
the uniform measure on partitions is, up to a constant, the inverse of the ﬁrst Jacobi
theta-function: ∑
x∈Z′
ρ1(x)ξx = (t;t)∞/θ1(ξ;t).
Proof of Theorem 2.2. We will provide a proof for the algebraic variant of the theo-
rem when both sides are considered as formal series, see Remark 2 .3. The numeric
equality in the analytic setting is a mere corollary: Under the converg ence condi-
tions stated in Remark 2.3 the formal series in both sides are absolut ely convergent,
and hence the fact that they coincide termwise implies that their sum s are equal.
Our proof is based on the following well known statement:
Let X be a ﬁnite set; let L be a |X|×| X| matrix with rows and columns marked by
the points of X with matrix elements from an algebra A, and assume that det(1+ L)
is an invertible element of A. Consider an A–valued measure on the set 2 X of all
subsets of X given by
Prob(X) = detLX
det(1 +L),
where LX is the symmetric submatrix of L corresponding to X:
LX = ‖L(xi,xj)‖xi,xj∈X.
Then the correlation functions of this measure are also given by mino rs of a matrix:
For any Y ⊂ X
ρ(Y ) = Prob {X ∈ 2X |Y ⊂X} = detKY,

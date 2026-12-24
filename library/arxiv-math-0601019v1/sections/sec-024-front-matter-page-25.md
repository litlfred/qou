---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-024-front-matter-page-25
section_title: "Front matter (page 25)"
section_number: null
pages: 25-25
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 25
The relations (i) and (iii) clearly remain unchanged when restricted to Z′(m):
K (m)
+ [σ,σ ] = 1 +K (m)
− [σ,σ ], Q (m)K (m)
− [N,τ ] = −K (m)
+ [0,τ ].
Hence,
(
(1 +L(m))K (m))
xy =L(m)
xy + O
(
min{m + 1
2 −y, y−m − 1
2 }
)
.
Multiplying by ( 1 +L(m))−1 on the left and using Lemma 2.11(ii) we obtain
K (m)
xy =
(
(1 +L(m))−1L(m))
xy + O
(
min{m + 1
2 −y, y−m − 1
2 }
)
.
Since min {m + 1
2 −y, y−m − 1
2 } → ∞ as m → ∞ for any ﬁxed y, the needed
convergence follows. The proof of Theorem 2.2 is complete. □
3. Bulk scaling limit
As was mentioned in §1, the presence of the parameter t is crucial for deﬁning
the periodic Schur process; at t = 1 the partition function is, generally speaking,
inﬁnite. Thus, one might expect that if t → 1− then the random Young diagrams
become large. Indeed, this is correct: In the analytic setting we will show that as
t → 1−, the density function of the scaled random point conﬁguration | lnt|·L (λ(τ ))
tends to a nontrivial limit, and this limit is independent of τ . The main result of
this section is the computation of the local limit of the correlation fun ctions of the
periodic Schur process and its shift-mixed modiﬁcation near points o f ﬁxed global
limit density.
Denote r = lnt−1. Throughout this section we assume that r> 0 (equivalently,
0 < t <1), and also that the convergence conditions of Remark 2.3 are sat isﬁed.
Namely, we assume that |an[k]|, |bn[l]|< const ·Rn for some 0 <R< 1 and all 1 ≤
k,l ≤N , and we also assume that | arg(z)|<π .
Recall the notation Ak =∑ N
m=1ak[m], Bk =∑ N
m=1bk[m], introduced in §1.
Theorem 3.1. (i) Assume that Ak = Bk for all k = 1, 2,... . Then, as t → 1,
the dynamical correlation functions of the shift-mixed per iodic Schur process have
a limit in the following sense: Choose x1(t),...,x n(t) ∈ Z′ such that as t → 1,
rxk(t) →γ for all k = 1,...,n and some γ ∈ R, and all pairwise distances xi −xj =
xi(t) −xj (t) are independent of t. Then for any 1 ≤τ1,...,τ n ≤N
lim
t→1
ρshift
n (τ1,x 1(t);...,τ n,xn(t)) = det
[
K(z,γ )
τi,τj (xi −xj )
]n
i,j=1,
where the correlation kernel has the following form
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
n≥1
∑ τ
k=σ+1(an[k]ζ−n+bn[k]ζn)
)
1+z−1 exp
(
γ−∑
n≥1(Anζ−n+Bnζn)
) dζ
ζd+1, σ ≤τ,
− 1
2πi
∮
|ζ|=1
exp
(∑
n≥1
∑ σ
k=τ +1(an[k]ζ−n+bn[k]ζn)
)
1+z exp
(
−γ+∑
n≥1(Anζ−n+Bnζn)
) dζ
ζd+1, σ>τ.
(ii) Under the same assumptions the dynamical correlation f unctions of the periodic
Schur process converge to the limiting expression above eva luated at z = 1:
lim
t→1
ρn(τ1,x 1(t);...,τ n,xn(t)) = det
[
K(1,γ)
τi,τj (xi −xj)
]n
i,j=1.

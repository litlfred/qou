---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-019-front-matter-page-20
section_title: "Front matter (page 20)"
section_number: null
pages: 20-20
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
20 ALEXEI BORODIN
Let us split the sum in the right-hand side into two parts — over partit ions ρ of
length ≤l and>l . The second part has terms of degree at least 2( l+1) −ℓ(λ)−ℓ(ν)
and thus can be ignored. The ﬁrst part can be rewritten using the J acobi-Trudi
formula (see [Macd, §I (5.4)]) as:
∑
ρ1≥ρ2≥···≥ρl≥0
det[hρi−i−λj +j(b)]l
i,j=1 det[hρi−i−νj +j(a)]l
i,j=1,
where hn’s are the homogeneous symmetric functions; hn = 0 for n <0. By the
Cauchy-Binet formula the last sum is readily seen to be equal to
det
[∑
k≥−l
hk−λi+i(b)hk−νj +j(a)
]l
i,j=1
,
and the sum inside the determinant is equal to the needed matrix elem ent of L
because for p,q ≥ −l we have
∑
k≥−l
hk−p(b)hk−q(a) =
∑
k∈Z
hk−p(b)hk−q(a) =
∑
k∈Z
hk+q−p(b)hk(a)
and
∑
n∈Z
∑
k∈Z
hk+n(b)hk(a)ζn =
∑
k1∈Z
hk1(b)ζk1
∑
k2∈Z
hk2(a)ζ−k2
= exp
∑
n≥1
(
pn(a)ζ−n +pn(b)ζn)
. □
It is convenient to introduce separate notations for the two value s of the kernel
entering the statement of Theorem 2.2: Deﬁne K+(σ,x ;τ,y ) and K−(σ,x ;τ,y )
through the generating functions
∑
x,y∈Z′
K+(σ,x ;τ,y )ζxηy = F (σ,ζ )
F (τ,η−1)
∑
m∈Z′
(ζη )m
1 + (ztm)−1 ,
∑
x,y∈Z′
K−(σ,x ;τ,y )ζxηy = − F (σ,ζ )
F (τ,η−1)
∑
m∈Z′
(ζη )m
1 +ztm .
We will denote by K±[σ,τ ] the Z′ × Z′ matrices with matrix elements
(K±[σ,τ ])xy =K±(σ,x ;τ,y ).
Here σ and τ are allowed to take values between 0 and N .
Lemma 2.10. (i) For any σ ∈ {0,...,N } we have K+[σ,σ ] = 1 +K−[σ,σ ].
(ii) For any σ,τ ∈ {0,...,N − 1} we have L[σ + 1]K±[σ,τ ] = K±[σ + 1,τ ].
(iii) For any τ ∈ {0,...,N } we have QK−[N,τ ] = −K+[0,τ ].
Proof. All these statements are proved by simple algebraic manipulations.

---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-020-front-matter-page-21
section_title: "Front matter (page 21)"
section_number: null
pages: 21-21
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 21
For (i) we have
∑
x,y∈Z′
(K+(σ,x ;σ,y ) −K−(σ,x ;σ,y ))ζxηy = F (σ,ζ )
F (σ,η−1)
∑
m∈Z′
(ζη )m =
∑
m∈Z′
(ζη )m
whence K+[σ,σ ] −K−[σ,σ ] = 1.
The formula (ii) follows from the deﬁnitions of L[σ],K±[σ,τ ], and the fact that
(
exp
∑
n≥1
(
an[σ + 1]ζ−n +bn[σ + 1]ζn))
F (σ,ζ ) = F (σ + 1,ζ ).
Finally, for (iii) we have
∑
x,y∈Z′
(QK−[N,τ ])xyζxηy = −zF (N,tζ )
F (τ,η−1)
∑
m∈Z′
(tζη )m
1 +ztm
= − F (0,ζ )
F (τ,η−1)
∑
m∈Z′
(ζη )m
1 + (ztm)−1 = −
∑
x,y∈Z′
(K+[0,τ ])xyζxηy. □
The relations of Lemma 2.10 immediately imply that if we introduce a X × X
matrix K which has the block form
K =


K+[0, 0] K+[0, 1] K+[0, 2] ... K +[0,N ]
K−[1, 0] K+[1, 1] K+[1, 2] ... K +[1,N ]
K−[2, 0] K−[2, 1] K+[2, 2] ... K +[2,N ]
... ... ... ... ...
K−[N, 0] K−[N, 1] K−[N, 2] ... K +[N,N ]


(the (σ,τ )-block is equal to K+[σ,τ ] if σ ≤ τ , and to K−[σ,τ ] otherwise), then
we have the matrix relation ( 1 +L)K = L. In order to extract the probabilistic
meaning of this relation we need to introduce certain ﬁnite point appr oximations
of the shift-mixed periodic Schur process.
For any m = 1, 2,... denote by Z′(m) the subset of Z′ consisting of 2 m half-
integers situated symmetrically around 0:
Z′(m) =
{
−m + 1
2, −m + 3
2,..., − 1
2, 1
2,...,m − 3
2,m − 1
2
}
.
Denote also by L(m)[σ], K (m)
± [σ,τ ], and Q(m) the restrictions of the Z′ × Z′
matrices L[σ], K±[σ,τ ], and Q to Z′(m) × Z′(m), and denote by L(m) and K (m)
the block matrices built from L(m)[σ], K (m)
± [σ,τ ], Q(m) in the same way as L and
K are built from L[σ], K±[σ,τ ], Q. Set
X(m) = Z′(m) ⊔ · · · ⊔ Z′(m) ( N + 1 copies).
Note that
L(m) =L
⏐⏐
X(m)×X(m), K (m) =K
⏐⏐
X(m)×X(m).

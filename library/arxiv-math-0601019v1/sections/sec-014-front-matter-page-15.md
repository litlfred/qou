---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-014-front-matter-page-15
section_title: "Front matter (page 15)"
section_number: null
pages: 15-15
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 15
Proof. Follows directly from the deﬁnition of the shift-mixed process. □
The reason for introducing the shift-mixed process is the fact tha t this process is
determinantal , i.e., its correlation functions can be written as certain determinant s.
To make an exact statement we need additional notation.
For any τ = 1,...,N set
F (τ,ζ ) = exp
∑
n≥1
(
ζn
1 −tn
τ∑
k=1
bn[k] + (tζ)n
1 −tn
N∑
k=τ +1
bn[k]
− (t/ζ)n
1 −tn
τ∑
k=1
an[k] − (1/ζ)n
1 −tn
N∑
k=τ +1
an[k]
)
= exp
∑
n≥1
(
(sNζ)n
1 −snN
N +τ∑
k=τ +1
~bn[k]s−kn − (1/ζ)n
1 −snN
N +τ∑
k=τ +1
~an[k]skn
)
.
Theorem 2.2. The dynamical correlation functions of the shift-mixed per iodic
Schur process have determinantal form
ρshift
n (τ1,x 1;... ;τn,xn) = det[K(τi,xi;τj,xj )]n
i,j=1
where the generating series of the correlation kernel K(σ,x ;τ,y ) has the form
∑
x,y∈Z′
K(σ,x ;τ,y )ζxηy =



F (σ,ζ )
F (τ,η−1)
∑
m∈Z′
(ζη )m
1 + (ztm)−1 , σ ≤τ,
− F (σ,ζ )
F (τ,η−1)
∑
m∈Z′
(ζη )m
1 +ztm , σ>τ.
Remark 2.3. Similarly to Proposition 1.1, the formula above carries two state-
ments: One holds in the algebra of formal series in Λ ⊗2N [t] withz being an arbitrary
nonzero complex number. To decompose the right-hand side into a s eries in t one
uses the expansions
1
1 +ztm =
{ ∑
i≥0(−ztm)i, m> 0,
−∑
i≥1(−ztm)−i, m< 0,
1
1 + (ztm)−1 = 1 − 1
1 +ztm .
The other statement is a numeric equality which we prove under the f ollowing
convergence conditions:
an[k],bn[l] = O(Rn) for some 0 <R< 1 and all 1 ≤k,l ≤N ;
|t|< 1; z ⁄= 0, −t± 1
2, −t± 3
2,... .
These conditions guarantee that the generating function above is an analytic func-
tion in ζ and η varying in an annulus either slightly outside or slightly inside the
unit circle (depending on whether σ ≤τ orσ>τ ), and the values of the kernel are
obtained as the Laurent coeﬃcients of this function; see also the n ext remark.

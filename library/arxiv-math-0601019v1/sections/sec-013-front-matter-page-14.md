---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-013-front-matter-page-14
section_title: "Front matter (page 14)"
section_number: null
pages: 14-14
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
14 ALEXEI BORODIN
2. Correlation functions
For any λ ∈ Y set
L(λ) =
{
λi −i + 1
2
}
i≥1 ⊂ Z′ = Z + 1
2.
By deﬁnition, the nth dynamical correlation function of the periodic Schur process
is the probability that the random point conﬁgurations L(λ(τk)) contain some ﬁxed
points xk ∈ Z′ for all k = 1,...,n :
ρn(τ1,x 1;... ;τn,xn) = 1
Z(N,t,a,b )
∑
(λ,µ) :xk∈L(λ(τk )),k =1,n
W(λ,µ ).
Some of the time moments τk may coincide, but if ( τi,xi) = (τj,xj) for i ⁄=j then
the correlation function vanishes.
In order to compute the correlation functions it is convenient to int roduce a
modiﬁcation of the periodic Schur process which we call the shift-mixed periodic
Schur process.
The shift-mixed process is a measure on point conﬁgurations in the d isjoint union
of N copies of Z′ obtained as follows. Let us take in the ith copy of Z′ the point
conﬁguration L(λ(i)), where ( λ(1),...,λ (N )) form the periodic Schur process, and
let us shift all these N point conﬁgurations simultaneously by a random integer S
distributed according to
Prob{S} =zSt
S2
2 /θ3(z;t).
Here z ⁄= 0 is a new parameter, and θ3(z;t) = ∑
S∈ZzSt
S2
2 is the partition
function of the weights zSt
S2
2 which also happens to be one of the Jacobi theta-
functions, see e.g. [Er,13.19].
To summarize, in the shift-mixed periodic Schur process the weight o f the point
conﬁguration of the form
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
is equal to zSt
S2
2
∑
µ W(λ,µ ), all point conﬁgurations not of this form have weight
zero, and the partition function is equal θ3(z;t)Z(N,t,a,b ).
Since
θ3(z;t) =
∏
n≥1
(1 −tn) ·
∏
n= 1
2, 3
2, 5
2,...
(1 +tnz)(1 +tn/z),
see e.g. [Er, 13.19(16)], we will always assume that z ⁄= −t± 1
2, −t± 3
2,... , so that
the partition function is never zero.
The dynamical correlation functions of the shift-mixed process ar e deﬁned in the
same way as those of the initial process; we will denote them by ρshift
n .
Proposition 2.1. The dynamical correlation functions of the periodic Schur p ro-
cess and its shift-mixed modiﬁcation are related as follows :
ρn(τ1,x 1;... ;τn,xn) = constant term in z of
{
θ3(z;t)ρshift
n (τ1,x 1;... ;τn,xn)
}
,
ρshift
n (τ1,x 1;... ;τn,xn) = 1
θ3(z;t)
∑
S∈Z
zSt
S2
2 ρn(τ1,x 1 −S;... ;τn,xn −S).

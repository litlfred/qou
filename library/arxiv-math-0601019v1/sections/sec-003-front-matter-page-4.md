---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-003-front-matter-page-4
section_title: "Front matter (page 4)"
section_number: null
pages: 4-4
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
4 ALEXEI BORODIN
mapped to the space of point conﬁgurations in {1,...,N } × Z′ via
(λ,S ) ↦→
{
S +λ(1)
i −i + 1
2
}
i≥1 ⊔... ⊔
{
S +λ(N )
i −i + 1
2
}
i≥1.
In other words, all points of the random point conﬁguration of the periodic Schur
process are shifted by an independent integral valued random var iableS distributed
as above. Here z is a new complex parameter.
The normalization constant of the S-distribution is the inverse of one of the
Jacobi theta-functions
θ3(z;t) =
∑
S∈Z
zSt
S2
2 =
∏
n≥1
(1 −tn)
∏
n= 1
2, 3
2, 5
2,...
(1 +tnz)(1 +tn/z),
see e.g. [Er, 13.19(16)]. We assume that z ⁄= −t± 1
2, −t± 3
2,... , so that θ3(z;t) ⁄= 0 .
The correlation functions of the shift-mixed process are deﬁned in the same way
as those of the initial process, and we denote these new functions asρshift
n . It is not
hard to see that ρn is equal to the constant term in z of θ3(z;t)ρshift
n .
In order to state our ﬁrst result, we need to introduce more nota tion. Set
am[k] := 1
mpm(a[k]), bm[k] := 1
mpm(b[k]), where pk’s are the Newton power sums.
For any τ = 1,...,N denote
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
.
Theorem A. The correlation functions of the shift-mixed periodic Schu r process
have determinantal form: For any n ≥ 1 and (τ1,x 1),..., (τn,xn) ∈ {1,...,N }× Z′
we have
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
This statement can be understood in two diﬀerent ways — as a forma l identity
of series in Λ ⊗2N [t] or as a numeric equality under suitable convergence conditions.
Ramanujan’s summation formula for 1ψ1-series shows that the two series in the
formula above are expansions of one and the same holomorphic func tion in two
disjoint annuli. This function can be expressed in terms of Jacobi th eta-functions,
see Remark 2.4 below for details.
Fort = 0 Theorem A yields the determinantal formula for the correlation f unc-
tions of the conventional Schur process initially proved in [OR1], see a lso [J1] and

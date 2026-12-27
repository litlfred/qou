---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-012-front-matter-page-13
section_title: "Front matter (page 13)"
section_number: null
pages: 13-13
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 13
where to sum over λ’s we used the well-known formula
∑
λ
sλ/µ(α)sλ/ˆµ(β) = H(α;β)
∑
κ
sµ/κ(β)sˆµ/κ(α),
see [Macd, Ex. I.5.26]. Applying the same trick to sum over µ’s we get
Z(N,t,a,b ) = H(s~a[1];~b[N ])H(s~a[2];~b[1])...H (s~a[N ];~b[N − 1])
×H(s2~a[1];~b[N − 1])H(s2~a[2];~b[N ])...H (s2~a[N ];~b[N − 2])
×
∑
κ,ρ
s|κ(1)|+|κ(2)|+···+|κ(N )|
×sκ(N )/ρ(1) (s2~a[2])sκ(1)/ρ(1) (~b[N ]) · · ·sκ(N −1)/ρ(N ) (s2~a[1])sκ(N )/ρ(N ) (~b[N − 1]).
Continuing in the same fashion after N summations we obtain
Z(N,t,a,b ) =
∏
k>l
H
(
sk−l~a[k];~b[l]
)∏
k≤l
H
(
sN +k−l~a[k];~b[l]
)
·Z(N,t,s Na,b ).
Iterating the above procedure we arrive at the ﬁnal formula notin g that both in the
formal and analytic settings
lim
n→∞
Z(N,t,t na,b ) = Z(N,t, trivial,b ) =
∏
n≥1
1
1 −tn . □
Remark 1.4. Using the formula
∑
λ,µ,ν
sκ/µ(α)sλ/µ(β)sλ/ν (γ)sσ/ν (δ) = H(β;γ)
∑
µ,ν,ρ
sκ/µ(α)sµ/ρ(γ)sν/ρ (β)sσ/ν (δ)
=H(β;γ)
∑
ρ
sκ/ρ(α,γ )sσ/ρ(β,δ )
one readily sees that the projection of the periodic Schur process to
λ(0),λ (k1),...,λ (kM −1),λ (kM ) =λ(N )
is again a periodic Schur process with a shorter period M and modiﬁed specializa-
tions
ˆan[1] =
k1∑
i=1
an[i], ˆan[2] =
k2∑
i=k1+1
an[i], ..., ˆan[M ] =
N∑
i=kM −1+1
an[i],
ˆbn[1] =
k1∑
i=1
bn[i], ˆbn[2] =
k2∑
i=k1+1
bn[i], ..., ˆbn[M ] =
N∑
i=kM −1+1
bn[i].
This fact can be used to deﬁne periodic Schur processes with continuous time .

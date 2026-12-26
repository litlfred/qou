---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-011-front-matter-page-12
section_title: "Front matter (page 12)"
section_number: null
pages: 12-12
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
12 ALEXEI BORODIN
Proposition 1.1. The partition function of the periodic Schur process has the form
Z(N,t,a,b ) =
∏
n≥1
1
1 −tn exp


∞∑
n=1
n
( ∑
1≤l<k≤N
an[k]bn[l] + tnAnBn
1 −tn
)

=
∏
n≥1
1
1 −snN exp


∞∑
n=1
n
1 −snN
N∑
k,l=1
(
1k>ls(k−l)n + 1k≤ls(N +k−l)n
)
~an[k]~bn[l]

.
Remark 1.2. The equality above can be viewed either as an identity of formal
series in Λ ⊗2N [t] or as a numeric equality under the assumption that |t| < 1 and
the series ∑
n≥1nan[k]bn[l] are absolutely convergent for any k,l = 1,...,N .
Remark 1.3. Here is a diﬀerent way to write the formula for the partition function .
For two specializations α and β of Λ set
H(α;β) =
∑
λ∈Y
sλ(α)sλ(β).
If α and β are evaluations of symmetric functions at variables ( αn) and (βn) then
the Cauchy identity, see e.g. [Macd, §I (4.3)], reads H(α;β) =∏
i,j(1 −αiβj)−1. It
is also not hard to verify that H(α;β) = exp∑
n≥1pn(α)pn(β)/n. Hence,
Z(N,t,a,b ) =
∏
n≥1
1
1 −tn
∏
1≤l<k≤N
H(a[k];b[l])
∏
n≥1
N∏
k,l=1
H(tna[k];b[l])
=
∏
n≥1

 1
1 −snN
∏
k>l
H
(
s(k−l)n~a[k];~b[l]
)∏
k≤l
H
(
s(N +k−l)n~a[k];~b[l]
)

,
where the multiplication of a specialization α by a scalar q is deﬁned via
pn(q ·α) := qnpn(α), n ≥ 1.
Proof of Proposition 1.1. The argument uses the same idea as [Macd, Ex. I.5.28].
It is more convenient to work in terms of s,~a,~b. We have
Z(N,t,a,b ) =
∑
λ,µ
s|λ(1)|+|λ(2)|+···+|λ(N )|
×sλ(N )/µ(1) (~a[1])sλ(1)/µ(1) (~b[1]) · · ·sλ(N −1)/µ(N ) (~a[N ])sλ(N )/µ(N )(~b[N ])
=
∑
λ,µ
s|µ(1)|+|µ(2)|+···+|µ(N )|
×sλ(N )/µ(1) (s~a[1])sλ(1)/µ(1) (~b[1]) · · ·sλ(N −1)/µ(N ) (s~a[N ])sλ(N )/µ(N ) (~b[N ])
=H(s~a[1];~b[N ])H(s~a[2];~b[1])...H (s~a[N ];~b[N − 1])
∑
κ,µ
s|µ(1)|+|µ(2)|+···+|µ(N )|
×sµ(1)/κ(N )(~b[N ])sµ(1)/κ(1)(s~a[2]) · · ·sµ(N )/κ(N −1) (~b[N − 1])sµ(N )/κ(N ) (s~a[1])

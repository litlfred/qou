---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-031-front-matter-page-32
section_title: "Front matter (page 32)"
section_number: null
pages: 32-32
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
32 ALEXEI BORODIN
for somex0 =x0(ε) ∈ R that will be chosen later. Denote M (ε) = supx∈R−iε |g(x,ε )|.
The third integral can be estimated as follows:
⏐⏐⏐⏐
∫ +∞−iε
x0−iǫ
eiaxg(x,ε )dx
ex −e−x
⏐⏐⏐⏐ ≤M (ε)
∫ +∞−iε
x0−iǫ
eℜ(ax)dx
eℜx −e−ℜx
=eεℜaM (ε)
∫ +∞
x0
eℑ(a)ydy
ey −e−y ≤eεℜaM (ε)
∫ +∞
x0
dy
e(1−|ℑa|)y − 1
= eεℜaM (ε)
1 − |ℑa| ln
( e(1−|ℑa|)x0
e(1−|ℑa|)x0 − 1
)
.
Ifx0(ε) → 0 as ε → 0, then the last expression is bounded by const ·M (ε)| lnx0(ε)|,
which tends to 0 if x0(ε)>e− 1
M (ε) . A similar estimate holds for the ﬁrst integral. As
for the second integral, using the notation M′(ε) = sup
(−x0−iε,x0−iε)
| d
dx (eiaxg(x,ε ))|,
we have
⏐⏐⏐⏐
∫ x0−iε
−x0−iε
eiaxg(x,ε )dx
ex −e−x
⏐⏐⏐⏐ ≤M′(ε)
∫ x0
−x0
|y|dy
|ey−iε −e−y+iε| +
⏐⏐⏐⏐
∫ x0
−x0
g(−iε,ε )dy
ey−iε −e−y+iε
⏐⏐⏐⏐
≤ constM′(ε)x0 + M (ε)
2
⏐⏐⏐⏐ln(ex0−iε − 1) − ln(e−x0+iε − 1) − ln ex0−iε + 1
e−x0+iε + 1
⏐⏐⏐⏐
≤ const(M′(ε)x0 +M (ε)),
which tends to 0 if x(ε) → 0 as ε → 0. Thus, we proved that the term with g(x,ε )
tends to 0 as ε → 0.
The remaining term gives (we use ˆy = cosh(y)/ sinε below)
∫ ∞−iε
−∞−iε
eiaxdx
ex −e−x =eaε
∫ ∞
−∞
eiaydy
ey−iε −e−y+iε
=ieaε sinε
∫ ∞
−∞
cos(ay)(ey +e−y)dy
(ey −e−y)2 + 4 sin2ε +ieaε cosε
∫ ∞
−∞
sin(ay)(ey −e−y)dy
(ey −e−y)2 + 4 sin2ε
→ i
2 lim
ε→0
∫ ∞
−∞
cos(a · arccosh(ˆy sinε))dˆy
ˆy2 + 1 +
∫ ∞
−∞
sin(ay)dy
ey −e−y
= iπ
2 + iπ
2
eπa − 1
eπa + 1 = iπ
1 +e−πa . □
Lemma 3.3 implies that as t → 1,
G±(ζ) → ± exp
∑
n≥1
(
ζ−n
σ∑
k=1
an[k]−ζ−n
τ∑
k=1
an[k]−ζn
N∑
k=σ+1
bn[k]+ζn
N∑
k=τ +1
bn[k]
)
× 1
1 +e
∓
(
ln(z)−γ+∑
n≥1
(
Anζn+Anζ−n
)),
where the convergence is uniform in ζ varying over the unit circle, and in z varying
in a compact subset of C not touching the negative real semiaxis. Since
K(σ,x ;τ,y ) =
{ 1
2πi
∮
|ζ|=1G+(ζ) dζ
ζx−y+1 , σ ≤τ,
1
2πi
∮
|ζ|=1G−(ζ) dζ
ζx−y+1 , σ<τ,

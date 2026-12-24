---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-029-front-matter-page-30
section_title: "Front matter (page 30)"
section_number: null
pages: 30-30
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
30 ALEXEI BORODIN
and hence
∑
n≥1
⏐⏐⏐⏐ℜAnζn(1 −ξ−n) −Anζ−n(1 −ξn)
1 −tn
⏐⏐⏐⏐ =
∑
n≥1
⏐⏐⏐⏐ℜAn(ζ/ξ )n −An(ζ/ξ )−n
1 −tn
⏐⏐⏐⏐
≤ 2ǫr−1∑
n≥1
t−n(1 +ǫ)n|An|
is bounded as t → 1 because ǫr−1 → 0, and |An| = O(Rn) for a ﬁxed R < 1 as
n → ∞. Similar arguments imply that the derivative d
dξ
F (σ,ζ)
F (τ,ζξ −1) multiplied by r is
uniformly bounded.
Let us now look more carefully at the ratio in question when ξ is close to the
real line. Assume that | argξ| ≤ α with r ≪α ≪r
1
2 . Then, using the estimates
|ξ±n − 1 ∓n lnξ| ≤ (n| lnξ|)2 max{1, |ξ|n} ≤ const ·n2α2(1 +ǫ)n ≪n2r(1 +ǫ)n,
⏐⏐⏐⏐(1 −tn)−1 − 1
nr
⏐⏐⏐⏐ = |tn − 1 −nr|
(1 −tn)nr ≤ n2r2
nrtnnr =t−n,
and the fact that |An| =O(Rn) as n → ∞, we obtain
F (σ,ζ )
F (τ,ζξ−1) = (1 + F0(ξ)) · exp
(
r−1 lnξ
∑
n≥1
(
Anζn +Anζ−n))
× exp
∑
n≥1
(
ζ−n
σ∑
k=1
an[k] −ζ−n
τ∑
k=1
an[k] −ζn
N∑
k=σ+1
bn[k] +ζn
N∑
k=τ +1
bn[k]
)
,
where F0(ξ) uniformly converges to 0 as r → 0. Diﬀerentiating this relation with
respect to ξ and using the boundedness of F (σ,ζ)
F (τ,ζξ −1) andr d
dξ
F (σ,ζ)
F (τ,ζξ −1) as well as the
fact that
⏐⏐⏐⏐⏐exp
(
r−1 lnξ
∑
n≥1
(
Anζn +Anζ−n))⏐⏐⏐⏐⏐ = exp
(
r−1 ln(1 ±ǫ)
∑
n≥1
(
Anζn +Anζ−n))
→ 0
asr → 0, we see that rF′
0(ξ) is uniformly bounded in both ξ ranging over the arch
| argξ| ≤ α, |ξ| = 1 ±ǫ, and ζ ranging over the unit circle.
We can now proceed to evaluating the asymptotics of the integral o verξ. Set
G±(ζ) = −
∏
n≥1(1 −tn)3
θ3(z;t) (2πi)
∮
|ξ|=1±ǫ
F (σ,ζ )
F (τ,ζξ−1)
θ3(zξ;t)
θ3(−ξt− 1
2 ;t)
dξ
ξy+ 1
2
.
According to the hypothesis of Theorem 3.1, we assume that y = γr−1(1 +o(1)).
Note that |ξy+ 1
2 | → 1 as r → 0, because ǫr → 0.
Let us split the circle |ξ| = 1 ±ǫ into three parts: | argξ| ≥ δ with δ >0 taken
from Proposition 3.2(i); α ≤ | argξ|<δ with r ≪α ≪r
1
2 ; and | argξ|<α .
The integral over the ﬁrst part tends to zero (uniformly in ζ on the unit circle)
because f (ξ) of Proposition 3.1 converges to 0 and the factors F (σ,ζ)
F (τ,ζξ −1) andξ−y− 1
2
remain bounded.

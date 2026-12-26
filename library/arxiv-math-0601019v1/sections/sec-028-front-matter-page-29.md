---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-028-front-matter-page-29
section_title: "Front matter (page 29)"
section_number: null
pages: 29-29
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 29
which goes to 0 as r → 0. Finally, if ℜv >0 and ℜ(v +w)> 1
2 then the bound has
the form
const ·r−1e2π2(ℜv(1−2ℜw)+2(ℜv+ℜw− 1
2 )−2ℜv)r−1
= const ·r−1e−2π2(ℜv−1)(1−2ℜw)r−1
which is also small as r → 0. This takes care of the ﬁrst statement (about uniform
convergence to 0) of Proposition 3.2(i).
Since |ℜw| < 1
2 , we can choose δ > 0 such that |ℜw ± δ
2π | < 1
2 . Then for ξ
with | arg(ξ)| = 2π|ℜv|< δwe have ℜ(v +w − 1
2 )< 0, and the two factors in the
numerator of the approximation for f (ξ) above uniformly converge to 1 as r → 0
with their derivatives with respect to v multiplied by r are uniformly bounded.
Thus,
f (ξ) ∼ 2πie− 4π2 vw
r −πiv
r
(
e
−2π2v
r −e
2π2v
r
)
as desired. It is also immediately visible that all the estimates above ar e uniform
inz varying in a compact set bounded away from the negative semiaxis. T he proof
of (i) is complete.
The proof of (ii) follows the arguments used above to prove the ﬁrs t part of (i).
There are two diﬀerences in estimates: the range of ℜw is now the whole segment
[− 1
2, 1
2 ] rather than a closed subset of the interval ( − 1
2, 1
2 ), and since ℜv is not
bounded away from 0, we have an additional potentially small factor of the form(
1 −e± 4π2 v
r
)
in the denominator. We have
arg
(
e± 4π2 v
r
)
= ± 4π2ℑv
r = ± 2π
r ln(1 ±ǫ) ∼ ± 2πǫ
r
and hence
⏐⏐⏐1 −e± 4π2 v
r
⏐⏐⏐ ≥ const 2πǫ
r . Adding this estimate to those derived above
yields the needed bound. □
Our next step is to compute the asymptotics of the ratio F (σ,ζ )/F (τ,ζξ−1) from
the integral representation of the correlation kernel given in the beginning of the
proof of Theorem 3.1. Recall that the deﬁnition of the function F (τ,ζ ) was given
just before Theorem 2.2. After simple manipulations, using the assu mption that
Bk =Ak for k ≥ 1, we obtain
F (σ,ζ )
F (τ,ζξ−1) = exp
∑
n≥1
1
1 −tn
(
Anζn(1 −ξ−n) −Anζ−n(1 −ξn)
)
× exp
∑
n≥1
(
ζ−n
σ∑
k=1
an[k]−ζn
N∑
k=σ+1
bn[k]−(ζ/ξ )−n
τ∑
k=1
an[k]+(ζ/ξ )n
N∑
k=τ +1
bn[k]
)
.
For any σ and τ this expression viewed as a function in ( ζ,ξ ) ranging over the
circles |ζ| = 1, |ξ| = 1 ±ǫ, remains uniformly bounded away from 0 and ∞ ast → 1
if 0 <ǫ ≪r. Indeed, the boundedness of the second factor is obvious, while f or the
ﬁrst factor we have
1 −tn ≥nrtn,
⏐⏐ξ±n − (ξ/|ξ|)±n⏐⏐ = |(1 ±ǫ)±n − 1| ≤ nǫ(1 +ǫ)n

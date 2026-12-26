---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-027-front-matter-page-28
section_title: "Front matter (page 28)"
section_number: null
pages: 28-28
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
28 ALEXEI BORODIN
Writing down the products for θ3’s explicitly we obtain
θ3
(
e
4π2w
r ;e− 4π2
r
)
= Π 0 ·
∏
n≥0
(
1 +e
4π2(w−n− 1
2 )
r
)(
1 +e
4π2 (−w−n− 1
2 )
r
)
,
θ3
(
e
4π2(v+w)
r ;e− 4π2
r
)
= Π 0 ·
(
1 +e
4π2(v+w− 1
2 )
r
)(
1 +e
4π2(−v−w− 1
2 )
r
)
×
∏
n≥0
(
1 +e
4π2 (v+w−n− 3
2 )
r
)(
1 +e
4π2 (−v−w−n− 3
2 )
r
)
,
θ3
(
−e
4π2(v+ 1
2 )
r ;e− 4π2
r
)
= Π 0 ·
(
1 −e
4π2v
r
)
×
∏
n≥0
(
1 −e
4π2(v−n−1)
r
)(
1 −e
4π2(−v−n−1)
r
)
,
where Π 0 =∏
n≥1
(
1 −e− 4π2 n
r
)
→ 1 as r → 0. Using the principal branch of the
logarithm we may assume that
ℜv = 1
2π argξ ∈ [− 1
2, 1
2 ] and ℜw = 1
2π argz ∈ (− 1
2, 1
2 )
(recall that | argz|<π by assumption).
It is readily seen that under these conditions, as r → 0, all three products over
n ≥ 0 in the formulas above uniformly tend to 1 while their derivatives with r espect
to v multiplied by r are uniformly bounded. The remaining factors are
f (ξ) ∼
2πie
2π2v(1−2w)
r −πiv
(
1 +e
4π2(v+w− 1
2 )
r
)(
1 +e
4π2(−v−w− 1
2 )
r
)
r
(
1 −e
4π2 v
r
) .
Assume ﬁrst that ℜv is bounded away from 0 (that is, ξ is bounded away from
ξ = 1 ±ǫ). Note that since ǫ ≪r, we have ℑv = 1
2π ln |1 ±ǫ| =o(r) and
ℜ(v(1 − 2w)) = ℜv(1 − 2ℜw) +o(r).
If ℜv <0 and ℜ(v +w) ≥ − 1
2 then the absolute value of the asymptotic expression
for f (ξ) above is bounded by
const ·r−1e2π2ℜv(1−2ℜw)r−1
which uniformly converges to 0 as r → 0. If ℜv <0 and ℜ(v +w)< − 1
2 then the
bound is
const ·r−1e2π2(ℜv(1−2ℜw)−2ℜv−2ℜw−1)r−1
= const ·r−1e−2π2(ℜv+1)(2ℜw+1)r−1
which also goes to 0 as r → 0. If ℜv >0 and ℜ(v +w) ≤ 1
2 then |f (ξ)| is bounded
by
const ·r−1e2π2(ℜv(1−2ℜw)−2ℜv)r−1
= const ·r−1e−2π2ℜv(1+2ℜw)r−1

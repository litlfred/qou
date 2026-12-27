---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-032-front-matter-page-33
section_title: "Front matter (page 33)"
section_number: null
pages: 33-33
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
PERIODIC SCHUR PROCESS AND CYLINDRIC PARTITIONS 33
this completes the proof of part (i) of Theorem 3.1.
In order to prove Theorem 3.1(ii) we will use Proposition 2.1, which (alo ng with
Theorem 3.2) implies
ρn(τ1,x 1;... ;τn,xn) = 1
2πi
∮
|z|=1
det[K(τi,xi;τj,xj)]n
i,j=1θ3(z;t)dz
z .
Using the familiar notation w = 1
2πi lnz = 1
2π argz ∈ [− 1
2, 1
2 ] and applying the
imaginary Jacobi transform, we obtain
θ3(z;t) =
(2π
r
)1
2 e− 2π2 w2
r θ3
(
e
4π2w
r ;e− 4π2
r
)
(this formula was already used in the proof of Proposition 3.2 above) . The product
formula for θ3
(
e
4π2w
r ;e− 4π2
r
)
implies that this function of w remains uniformly
bounded on [ − 1
2, 1
2 ] as r → 0, and it uniformly converges to 1 on any open interval
inside [ − 1
2, 1
2 ].
Let us split the domain of integration overz in the formula forρn(τ1,x 1;... ;τn,xn)
above into two arches: | argz| ≤ c <π and | argz|>c , where c> 0 in a arbitrary
constant<π .
The integral over the ﬁrst arch, by Theorem 3.1(i), is equal to
(2π
r
)1
2
∫ c
2π
− c
2π
e− 2π2w2
r det
[
K(e2πiw,γ)
τi,τj (xi −xj)
]n
i,j=1dw +o(1)
as r → 0. Since
(2π
r
)1
2 e− 2π2w2
r converges to the delta-function at w = 0 as r → 0,
the integral above converges to det
[
K(1,γ)
τi,τj (xi −xj)
]n
i,j=1.
As for the integral over the arch | argz|>c , we use Proposition 3.2(ii) and the
boundedness of the ratio F (σ,ζ )/F (τ,ζξ−1) proved earlier to see that the absolute
value of the integrand is bounded by const ·ǫ−1r− 1
2e− c2
2r , which converges to 0 as
r → 0 as long as ln ǫ−1 ≪r. Since this does not contradict our previous assumption
that ǫ ≪ r, we may ignore the integral over the second arch in the limit r → 0.
This completes the proof of Theorem 3.1. □
Example 3.4. Consider the periodic Schur process with N = 1 and
an[1] = bn[1] =
{ ϑ, n = 1,
0, n> 1,
with an arbitrary ϑ > 0. This is equivalent to considering a probability measure
on pairs (λ ⊃µ) of partitions given by
Prob{λ,µ } =

e
c1
1−c1 c2
∏
n≥1
1
1 − (c1c2)n


−1
dim2(λ/µ)c|λ|
1 c|µ|
2
(|λ| − |µ|)!2 ,
wherec1 =tϑ2,c2 =ϑ−2, and dim(λ/µ) is the number of standard Young tableaux
of shape λ/µ. Here we used the relation
sλ/µ(a[1]) = sλ/µ(b[1]) = dim(λ/µ)ϑ|λ|−|µ|
(|λ| − |µ|)!

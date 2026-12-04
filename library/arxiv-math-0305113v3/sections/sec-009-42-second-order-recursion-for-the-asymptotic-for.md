---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-009-42-second-order-recursion-for-the-asymptotic-for
section_title: "Second-order recursion for the asymptotic formula"
section_number: 4.2
pages: 20-21
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
the right-hand side of (3) is also an approximate solution to (23). Se t
(27)
{
j12 j23 j13
j34 j14 j24
} ∞
q=exp(πi/r)
:= 2π cos(φ + π
4 )
r
3
2 |G+(l)|
1
4
.
Let ∆ r
ab be the second-order discrete Laplacian at step size 2 π/r,
(∆ r
abf )(l) = f (l − 2π/r) − 2f (l) + f (l + 2π/r).
Let T +
S denote the subset of R6 deﬁned by the inequalities (22) and |G+(τ )| ≥ 0,
that is, the set of edge lengths of non-degenerate tetrahedra.
Theorem 4.2.1. Let K be a compact subset of T +
S . There exists a constant C
and a second-order diﬀerence operator ǫ(r) with coeﬃcients bounded by Cr −2 for
r suﬃciently large such that
(∆ r
ab + 2 − 2 cos(θab) + ǫ(r))
(
|G+(l)|
1
2
sin θab
) 1
2{ j12 j23 j13
j34 j14 j24
} ∞
q=exp(πi/r)
vanishes on the relative interior of K.
Proof. Let θ = θab. By Taylor’s theorem
(28) φ(lab ± 2π
r ) = φ(lab) ± ∂φ
∂lab
2π
r (lab) + 1
2
∂2φ
∂lab
2
(2π
r
)2
(lab + ǫ)
for some ǫ ∈ [− 2π
r , 2π
r ]. Because K is compact, ∂2φ
∂lab 2 is bounded on an open
neighborhood of K. By 2.4.1 (m),
∂φ
∂lab
= r
2π θ, ∂2φ
∂lab
2 = r
2π
∂θ
∂lab
.
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 21
Thus
(29) cos( φ(lab ± 2π/r)) = cos( φ(lab) ± θ) − π
r
∂θ
∂lab
sin(φ(lab) ± θ) + O(r−2).
Similarly
sin−1/2(θ(lab ± 2π/r)) = sin −1/2(θ(lab)) ∓ π
r sin−3/2(θ(lab)) cos(θ) ∂θ
∂lab
+ O(r−2).
Expanding cos(φ(lab)±θ), sin(φ(lab)±θ) one ﬁnds that the O(1) and O(r−1) terms
cancel, which completes the proof. □
Remark 4.2.2. An examination of the proof shows that the constant C depends
linearly on an upper bound for ∂2θab
∂lab 2 .

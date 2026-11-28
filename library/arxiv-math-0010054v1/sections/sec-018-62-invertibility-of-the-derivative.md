---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-018-62-invertibility-of-the-derivative
section_title: "Invertibility of the derivative"
section_number: 6.2
pages: 25-27
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Invertibility of the derivative
To apply the implicit function theorem, we want the derivative D2F : E2 →E2 to be
invertible, where, as we calculated in the previous section,
D2F( ˙α) = P2(∗J ˙α).
25
The second variation calculation (25) shows that this is an injection for exact ˙α.
We now prove surjectivity. Note that if β is of type (2, 0) + (0, 2), P2(∗Jdβ) = 0, so
surjectivity for dβ ∈L2
k(Λ3) implies surjectivity on the transversal E2. We use the
following lemma (the proof is somewhat shorter in the K¨ahler case):
Lemma 16 If γ ∈L2
k+1(Λ1,1) is a real form which satisﬁes (d∗dγ)2,0 = 0, then there
exist a real form ρ ∈L2
k(Λ3) with d∗ρ = 0 and a complex form σ ∈L2
k+1(Λ2,2) such
that
dγ = ρ + ∂∗σ + ¯∂∗¯σ.
Proof:
The condition (d∗dγ)2,0 = 0 is equivalent to
¯∂∗∂γ = 0
(28)
Using the Green’s operator for the ¯∂-Laplacian, we write
∂γ = H + ¯∂G¯∂∗∂γ + ¯∂∗G¯∂∂γ = H + ¯∂∗G¯∂∂γ
(29)
from (28). Here H is the ¯∂-harmonic component.
Now if ¯∂θ = 0, applying the ∂¯∂-lemma to dθ we have dθ = ∂¯∂ν and so θ −¯∂ν is
closed. Moreover, by imposing the condition ¯∂∗ν = 0, if θ ∈L2
k, ν ∈L2
k+1. Similarly if
¯∂∗θ = 0, there is a form ν such that ψ = θ−¯∂∗ν is coclosed: d∗ψ = 0. Applying this to
the harmonic part H, which satisﬁes ¯∂∗H = 0, we have a coclosed form ψ = H −¯∂∗ν
and so from (29) a (2, 2) form σ = G¯∂∂γ −ν such that
∂γ = ψ + ¯∂∗σ.
Adding on the complex conjugate we obtain
dγ = ρ + ¯∂∗σ + ∂∗¯σ
as required.
✷
To continue with surjectivity, take dγ ∈E2. Since P2(dγ) = 0 if γ is of type (2, 0) +
(0, 2), we may assume that γ is of type (1, 1). From the lemma, we can write
dγ
=
ρ + ¯∂∗σ + ∂∗¯σ
=
ρ + (¯∂∗+ ∂∗)u + i(¯∂∗−∂∗)v
26
where σ = u + iv. Now v is of type (2, 2) so i(¯∂∗−∂∗)v = J(¯∂∗+ ∂∗)v = Jd∗v which
gives
Jd∗v = dγ −ρ −d∗u.
Since ρ is coclosed, d∗(ρ + d∗u) = 0 and thus the form ρ + d∗u is orthogonal to all
exact forms. Hence P2(Jd∗v) = P2(dγ) or
P2(∗Jd ∗v) = P2(dγ)
and we have surjectivity.
From the open mapping theorem the derivative is now
invertible.

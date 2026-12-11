---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-017-61-sobolev-spaces
section_title: "Sobolev spaces"
section_number: 6.1
pages: 23-25
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Sobolev spaces
If f(x, t) is a smooth family of functions f : Rm × Rn 7→R such that f(x, 0) has a
non-degenerate critical point at x = 0, then there is a neighbourhood U × V of (0, 0)
such for each t ∈V , f(x, t) has a unique non-degenerate critical point in U. To prove
this, we just apply the implicit function theorem to the map
(x, t) 7→Dxf.
We shall use this argument next in a Banach space context to translate the formal
results of the last section into a concrete construction of a moduli space.
Take a 3-form Ωon M deﬁning a complex structure satisfying the ∂¯∂-lemma, and
choose a Hermitian metric. We take a slice for the Diﬀ(M) action at Ωby looking
at the space of closed forms which are orthogonal to the orbit of Ω. Recall that the
tangent space of the orbit consists of forms dψ where ψ is real and of type (2, 0)+(0, 2),
so using
Z
M
(α, dψ) =
Z
M
(d∗α, ψ)
23
orthogonality is the condition
(d∗α)2,0 = 0.
We shall work with Sobolev spaces of forms L2
k(Λp), choosing k appropriately when
required. So let E be the Banach space
E = {α ∈L2
k(Λ3) : dα = 0
and
(d∗α)2,0 = 0}.
First we show that L2 orthogonal projection onto E is well-behaved in the Sobolev
norm.
Let G be the Green’s operator for the Laplacian ∆on forms. Then elliptic regularity
says that
G : L2
k(Λp) →L2
k+2(Λp)
and for any form α we have a Hodge decomposition
α = H(α) + d(d∗Gα) + d∗(Gdα)
(26)
where H(α) is harmonic. So given α ∈L2
k(Λ3) deﬁne ﬁrst the form α1 ∈L2
k(Λ3) by
α1 = H(α) + d(d∗Gα).
This is an L2 orthogonal projection to closed forms in the same Sobolev space. To
further project onto E we want to ﬁnd a form θ of type (2, 0) such that
α2 = α1 + d(θ + ¯θ)
satisﬁes (d∗α2)2,0 = 0. Write
d∗Gα = ρ + ν + ¯ν ∈L2
k+1(Λ2)
where ρ is of type (1, 1) and ν of type (2, 0). Then with ψ = θ + ν we want
(d∗d(ρ + ψ + ¯ψ))2,0 = 0
or, decomposing into types,
¯∂∗∂ρ + ∂∗∂ψ + ¯∂∗¯∂ψ = 0
or equivalently
(∂∗∂+ ¯∂∗¯∂)ψ = −¯∂∗∂ρ
(27)
Now ∂∗∂+ ¯∂∗¯∂is elliptic. Indeed it is the sum of two non-negative second order
operators ∂∗∂and ¯∂∗¯∂and the latter is itself elliptic on (2, 0) forms. The null space
24
consists of (2, 0) forms ψ satisfying ¯∂ψ = ∂ψ = 0 (the holomorphic 2-forms). It
follows that for each ψ in this null-space
Z
M
(¯∂∗∂ρ, ψ) =
Z
M
(ρ, ¯∂ψ) = 0
and so given ρ, we can solve the equation (27) for ψ. Using the Green’s operator for
∂∗∂+ ¯∂∗¯∂, we ﬁnd θ ∈L2
k+1(Λ2) as required.
Thus α2 = α1 + d(θ + ¯θ) ∈L2
k(Λ3) lies in the Banach space E, and the map α 7→α2
is a continuous projection, orthogonal in L2.
If α is harmonic, then dα = 0 and d∗α = 0 and so in particular (d∗α)2,0 = 0 and
α ∈E.
We then split E = E1 ⊕E2 where E1 is the ﬁnite-dimensional space of
harmonic forms and E2 the exact ones in E.
The Banach space E is L2-orthogonal to the orbit of Diﬀ(M) through Ωand hence is
transversal to the orbits through a neighbourhood of Ω. The functional Φ is smooth
for 3-forms α for which λ(α) < 0 at all points, so in order to deﬁne Φ on E we need
uniform estimates on α. The Sobolev embedding theorem tells us that in 6 dimensions
we can achieve this with L2
k(Λ3) for k > 3. Moreover in this range L2
k is a Banach
algebra and so multiplication is smooth. Thus in a Sobolev neighbourhood of Ω, Φ
is a smooth function on E. Its derivative at α is given (from (24)) by
δΦ( ˙α) = −
Z
M
ˆα ∧˙α =
Z
M
(∗ˆα, ˙α)ǫ =
Z
M
(P(∗ˆα), ˙α)ǫ
where P is orthogonal projection onto E.
The space E is transverse to the Diﬀ(M) orbits, and Φ is constant on these, so its
derivative is determined by its derivative as a function on E. We want the critical
points of Φ restricted to a cohomology class so if P2 denotes orthogonal projection
onto the exact forms E2, our critical points are the zeros of the function F : E →E2
deﬁned by
F(α) = P2(∗ˆα).

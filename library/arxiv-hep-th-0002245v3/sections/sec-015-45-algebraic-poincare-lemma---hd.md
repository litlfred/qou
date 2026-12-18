---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-015-45-algebraic-poincare-lemma---hd
section_title: "Algebraic Poincar´e lemma - H(d)"
section_number: 4.5
pages: 26-28
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
Let Ω be the algebra of local forms. The exterior (also called horizontal) diﬀerential
in Ω is deﬁned by d =dxµ∂µ with ∂µ given by formula (4.2).
The derivative d satisﬁes d2 = 0 because the dxµ anticommute while the ∂µ
commute. The complex (Ω ,d ) is called the horizontal complex. Its elements, the
local forms, are also called the horizontal forms, or just th e “forms”. The p-formsωp
satisfyingdωp = 0 are called closed, or cocycles (of d), the ones given by ωp =dωp−1,
which are necessarily closed, are called exact or coboundar ies (of d). The cohomology
group H(d, Ω) is deﬁned to be the space of equivalence classes of cocycle s modulo
coboundaries, [ωp] ∈H p(d, Ω) if dωp = 0 with ωp ∼ωp +dωp−1.
Integrands of local functionals are local n-forms. A local n-form ωn = dnxf
is exact, ωn = dωn−1 (with ωn−1 a local ( n − 1)-form), if and only if f is a total
derivative; one has
dnxf =dωn−1 ⇔ f =∂µjµ ⇔ δf
δφi = 0 ∀φi (4.10)
where the ﬁrst equivalence holds with ωn−1 = − 1
(n−1)!ǫµν1...νn−1dxν1...dx νn−1jµ and
the second one holds by theorem 4.1. Due to dωn = 0, theorem 4.1 can thus be
reformulated as the statement that local functionals are de scribed by H n(d, Ω), and
thatH n(d, Ω) is given by the equivalence classes [ ωn] having identical Euler-Lagrange
derivatives,ωn =fd nx ∼ω′n =f ′dnx if δ
δφi (f −f ′) = 0. An important result is the
following on the cohomology of d in lower form degrees.
Theorem 4.2 The cohomology of d in form degree strictly smaller than n is ex-
hausted by the constants in form degree 0,
0<p<n : dωp = 0 ⇔ ωp =dωp−1 ;
p = 0 : dω0 = 0 ⇔ ω0 = constant . (4.11)
Theorem 4.1 (part (i)) and theorem 4.2, which give the cohomo logy of d in the
algebra of local forms, are usually collectively referred t o as the “algebraic Poincar´ e
lemma”. The proof below applies to the case of a polynomial de pendence on deriva-
tives. Proofs covering the smooth case can be found in the lit erature cited at the end
of this section.
Proof: As in (4.6), we have the decomposition ω(x,dx, [φ]) = ω0 + ˜ω, where ω0 =
ω(x,dx, 0) and ˜ω(x,dx, [φ]) =
∫ 1
0
dλ
λ [Nω ](x,dx, [λφ]).
The conditiondω = 0 then implies separately dxµ ∂
∂xµ ω0 = 0 and d˜ω(x,dx, [φ]) = 0
because d is homogeneous of degree zero in λ and commutes with N.
Deﬁning ρ′ =xν ∂
∂dxν , we have {dxµ ∂
∂xµ ,ρ ′} =xµ ∂
∂xµ +dxν ∂
∂dxν . Using a homotopy
formula analogous to (4.6) for the variables xµ,dx µ, we get ω0(x,dx, 0) = ω(0, 0, 0) +
d
∫ 1
0
dλ
λ [ρ′ω0](λx,λdx, 0), which is the standard Poincar´ e lemma.
Let tν = ∑
k≥0kδ ν
(µ1δλ1
µ2...δ λk−1
µk) φi
(λ1...λk−1)
∂
∂φi
(µ 1...µ k )
. Then
[tν,∂ µ] = δν
µN. (4.12)
If one deﬁnes D+ν ˜ω =
∫ 1
0
dλ
λ [tν ˜ω](x,dx, [λφ]), one gets
[D+ν,∂ µ]˜ω =δν
µ ˜ω, (4.13)
because ∂µ is homogeneous of degree 0 in λ. With ρ =D+ν ∂
∂dxν , one has
{d,ρ }˜ω = [D+ν∂ν −dxµ ∂
∂dxµ ]˜ω = [∂νD+ν + (n −dxµ ∂
∂dxµ )]˜ω. (4.14)
Let α =n −p, for p<n . Apply the previous relation to a d-closed p-form ˜ωp to get
d˜ωp = 0 ⇒ ˜ωp =dρ
α ˜ωp − 1
α∂νD+ν ˜ωp. (4.15)
We want to use this formula recursively. In order to do so, we n eed some relations
for the operators Pm = ∂ν1...∂ νmD+ν1...D +νm where, by deﬁnition P0 = 1. (4.13)
implies [P1,d ]˜ω =d˜ω andP1Pm ˜ω = [Pm+1 +mPm]˜ω. The latter allows one to express
Pm in terms of P1: Pm ˜ω = Π m−1
l=0 (P1 −l)˜ω. If ˜ω is closed, it follows that dPm ˜ω = 0.
Together with (4.14) (applied to a p-formPm ˜ωp), this yields
d˜ωp = 0 ⇒ (α +m)Pm ˜ωp =dρPm ˜ωp −Pm+1 ˜ωp. (4.16)
Injecting this relation for m = 1 into (4.15), we ﬁnd
˜ωp =d[ρ
α − ρ
α(α + 1)P1]˜ωp + 1
α(α + 1)P2 ˜ωp.
Going on recursively, the procedure will stop because ˜ ωp is polynomial in derivatives:
the total number of derivatives contained ˜ωp is bounded by some ¯m, so that P ¯m+1 ˜ωp =
0. Hence, the ﬁnal result is d˜ωp = 0 ⇒ ˜ωp =dηp−1, with
ηp−1 =
¯m∑
m=0
(−)mρP m ˜ωp
α(α + 1) · · ·(α +m) , α =n −p.
This proves the theorem, by noting that ω(0, 0, 0) can never be d exact.
Note that the above construction preserves polynomiality: ηp−1 is polynomial in
the ﬁelds and their derivatives if ωp is.

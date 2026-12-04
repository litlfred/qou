---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-005-31-definition
section_title: "Definition"
section_number: 3.1
pages: 4-6
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
Following [11] we give the definition of the quantized algebra of functions Aq(g). It is valid
for any symmetrizable Kac–Moody algebra g. Let Oint(g) be the category of integrable left
Uq(g)-modules M such that, for any u∈M, there exists l≥ 0 satisfying ei1··· eilu = 0 for any
i1,...,i l∈I. Then Oint(g) is semisimple and any simple object is isomorphic to the irreducible
module V (λ) with dominant integral highest weight λ. Similarly, we can consider the category
Oint(gopp) of integrable right Uq(g)-modules Mr such that, for any v∈ Mr, there exists l≥ 0
satisfying vfi1··· fil = 0 for any i1,...,i l∈ I. Oint(gopp) is also semisimple and any simple
object is isomorphic to the irreducible module Vr(λ) with dominant integral highest weight λ.
Let uλ (resp. vλ) be a highest-weight vector of V (λ) (resp. Vr(λ)). Then there exists a unique
bilinear form (, )
Vr(λ)⊗V (λ)→ Q(q)
satisfying
(vλ,uλ) = 1 and ( vP,u ) = (v,Pu ) for v∈Vr(λ), u∈V (λ), P ∈Uq(g).
Let Uq(g)∗ be Hom Q(q)(Uq(g), Q(q)) and ⟨,⟩ be the canonical pairing between Uq(g)∗ and
Uq(g). The comultiplication ∆ of Uq(g) induces a multiplication of Uq(g)∗ by
⟨ϕϕ′,P⟩ =⟨ϕ⊗ϕ′, ∆(P )⟩ for P∈Uq(g), (7)
PBW Bases and Quantized Algebra of Functions 5
thereby giving Uq(g)∗ the structure of Q(q)-algebra. It also has a Uq(g)-bimodule structure by
⟨xϕy,P⟩ =⟨ϕ,yPx⟩ for x,y,P ∈Uq(g). (8)
We define the subalgebra Aq(g) of Uq(g)∗ by
Aq(g) =
{
ϕ∈Uq(g)∗;Uq(g)ϕ belongs to Oint(g) and ϕUq(g) belongs to Oint(gopp)
}
,
and call it the quantized algebra of functions.
The following theorem is the q-analogue of the Peter–Weyl theorem. See e.g. [11] for a proof.
Theorem 1. As a Uq(g)-bimoduleAq(g) is isomorphic to ⨁
λVr(λ)⊗V (λ), where λ runs over
all dominant integral weights, by the homomorphisms
Ψλ : Vr(λ)⊗V (λ)→Aq(g)
given by
⟨Ψλ(v⊗u),P⟩ = (v,Pu )
for v∈Vr(λ), u∈V (λ), and P∈Uq(g).
Let us now assume that g is a finite-dimensional simple Lie algebra. Then Aq(g) turns out
a Hopf algebra. See e.g. [9, Chapter 9]. Its comultiplication is also denoted by ∆.
LetR be the universal R matrix for Uq(g). For its explicit formula see e.g. [4, p. 273]. For
our purpose it is enough to know that
R∈ q(wt·,wt·) ⨁
β∈Q+
(U +
q )β⊗ (U−
q )−β, (9)
where q(wt·,wt·) is an operator acting on the tenor product uλ⊗uµ of weight vectors uλ, uµ of
weightλ,µ byq(wt·,wt·)(uλ⊗uµ) =q(λ,µ)uλ⊗uµ,Q+ =⨁
i Z≥0αi, and (U±
q )±β is the subspace
of U±
q (g) spanned by root vectors corresponding to ±β.
Fix λ, let {uλ
j} and{vλ
i} be bases of V (λ) and Vr(λ) such that ( vλ
i,uλ
j ) = δij, and ϕλ
ij =
Ψλ(vλ
i ⊗uλ
j ). Let R be the so-called constant R matrix for V (λ)⊗V (µ). Denoting the homo-
morphism Uq(g)→ End(V (λ)) by πλ, it is given as
R∝ (πλ⊗πµ)(σR), (10)
where σ stands for the exchange of the first and second components. The scalar multiple is
determined appropriately depending on g. The reason we apply σ is that it agrees to the
convention of [18]. R satisfies
R∆(x) = ∆′(x)R for any x∈Uq(g),
where ∆′ =σ◦ ∆. Define matrix elements Rij,kl byR(uλ
k⊗uµ
l ) =∑
i,jRij,kluλ
i⊗uµ
j . Define the
right action ofR onVr(λ)⊗Vr(µ) in such a way that ((vλ
i⊗vµ
j )R,uλ
k⊗uµ
l ) = (vλ
i⊗vµ
j,R (uλ
k⊗uµ
l ))
holds. Then we have (vλ
i⊗vµ
j )R =∑
k,lRij,klvλ
k⊗vµ
l . From
∑
m,p
Rij,mp⟨ϕλ
mkϕµ
pl,x⟩ =
∑
m,p
Rij,mp⟨ϕλ
mk⊗ϕµ
pl, ∆(x)⟩ =
∑
m,p
Rij,mp(vλ
m⊗vµ
p, ∆(x)(uλ
k⊗uµ
l ))
= ((vλ
i⊗vµ
j )R, ∆(x)(uλ
k⊗uµ
l )) = (vλ
i⊗vµ
j,R ∆(x)(uλ
k⊗uµ
l ))
=
∑
m,p
(vλ
i⊗vµ
j, ∆′(x)(uλ
m⊗uµ
p))Rmp,kl
6 A. Kuniba, M. Okado and Y. Yamada
=
∑
m,p
(vµ
j⊗vλ
i, ∆(x)(uµ
p⊗uλ
m))Rmp,kl
=
∑
m,p
⟨ϕµ
jp⊗ϕλ
im, ∆(x)⟩Rmp,kl =
∑
m,p
⟨ϕµ
jpϕλ
im,x⟩Rmp,kl
for any x∈Uq(g), we have
∑
m,p
Rij,mpϕλ
mkϕµ
pl =
∑
m,p
ϕµ
jpϕλ
imRmp,kl. (11)
We call such a relation RTT relation.

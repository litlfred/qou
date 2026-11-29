---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-007-33-the-complex-structure-on-u
section_title: "The complex structure on U"
section_number: 3.3
pages: 10-12
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
The complex structure on U
Proposition 5 The derivative J = DXφ ∈End(Λ3W ∗) of Xφ : U →Λ3W ∗at Ω
satisﬁes J2 = −1 and deﬁnes an integrable complex structure on U.
10
Proof:
We have seen that ˆˆΩ= −Ωand Xφ = −ˆΩ, so it follows that (DXφ)2 = −1.
This is an almost complex structure.
To prove integrability, it is easiest to use ﬂat coordinates x1, . . . , x20 on U.
The
symplectic form can be written ω = P
α,β ωαβdxα ∧dxβ with ωαβ constant. Let ωαβ
be the inverse matrix. In these coordinates, since Xφ is the Hamiltonian vector ﬁeld
of φ, the matrix of J = DXφ is
Jα
β =
X
γ
ωαγ
∂2φ
∂xγ∂xβ
(18)
Following [5], we deﬁne the complex functions z1, . . . , z20 by
zα = xα −i
X
β
ωαβ ∂φ
∂xβ
Then
dzα = dxα −i
X
β,γ
ωαβ
∂2φ
∂xβ∂xγ
dxγ = dxα −i
X
l
Jα
γ dxγ
Now
J(dzα) =
X
β
Jα
β (dxβ −i
X
l
Jβ
γ dxγ) =
X
β
Jα
β dxβ + idxα = idzα
so dzα is of type (1, 0). Since dzα+d¯zα = 2dxα spans the cotangent space at each point,
we can ﬁnd 10 independent functions amongst these which are local holomorphic
coordinates for U.
✷
At each Ωwe have the natural complex structure J on the vector space Λ3W ∗but W
itself is also complex with respect to IΩ. Take the type decomposition of Λ3W ∗⊗C
with respect to IΩ:
Λ3W ∗⊗C = Λ3,0 ⊕Λ2,1 ⊕Λ1,2 ⊕Λ0,3.
Proposition 6 The complex structure J = i on Λ3,0 ⊕Λ2,1 and −i on Λ1,2 ⊕Λ0,3.
Proof:
Given a ∈sl(W) let Xa be the vector ﬁeld on Λ3W ∗induced by the action.
This is a linear action. This means that DXa = ρ(a) where ρ is the representation at
the Lie algebra level, and Xa = ρ(a)Ωwhere Ωis the position vector.
11
Now φ is invariant under SL(W) so [Xa, Xφ] = 0, thus
J(Xa) = DXφ(Xa) = DXa(Xφ) = ρ(a)Xφ
(19)
But Xφ = −ˆΩfrom Proposition 4, and Xa = ρ(a)Ω, thus (19) can be written
J(ρ(a)Ω) = −ρ(a)ˆΩ
and since J2 = −1,
J(ρ(a)(Ω+ iˆΩ)) = −ρ(a)(ˆΩ−iΩ) = iρ(a)(Ω+ iˆΩ)
(20)
From (14)
ρ(a)(Ω+ iˆΩ) =
X
i,j
ai
jθj ∧ι(wi)(Ω+ iˆΩ)
and since Ω+ iˆΩis of type (3, 0), this is of type (3, 0) + (2, 1). The complex structure
J acts on it as i from (20).
Consider J acting on the vector ﬁeld Ω. We use (18) to calculate
J(Ω)α =
X
β,γ
ωαγxβ
∂2φ
∂xγ∂xβ
=
X
γ
ωαγ ∂φ
∂xγ
= −ˆΩα
since φ(Ω) is homogeneous of degree 2 and so ∂φ/∂xα has degree 1. It follows that
J(Ω+ iˆΩ) = i(Ω+ iˆΩ) so J acts as i on forms of type (3, 0).
Now SL(W) has orbits of real codimension one, and the position vector ﬁeld Ω
is transverse to the orbit so any vector of type (3, 0) + (2, 1) is a complex linear
combination of a vector ρ(a)(Ω+ iˆΩ) and Ω+ iˆΩand hence is acted on by J as i. ✷

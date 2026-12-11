---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-003-22-the-real-case
section_title: "The real case"
section_number: 2.2
pages: 5-7
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
The real case
Now suppose that W is a real 6-dimensional vector space and Ω∈Λ3W ∗. In this
case λ(Ω) ∈(Λ6W ∗)2 is real. If L is a real one-dimensional vector space, we say that
a vector u ∈L ⊗L = L2, is positive (u > 0) if u = s ⊗s for some s ∈L and negative
if −u > 0.
Proposition 2 Suppose that λ(Ω)̸ = 0 for Ω∈Λ3W ∗. Then
• λ(Ω) > 0 if and only if Ω= α+β where α, β are real decomposable 3-forms and
α ∧β̸ = 0
• λ(Ω) < 0 if and only if Ω= α + ¯α where α ∈Λ3(W ∗⊗C) is a complex
decomposable 3-form and α ∧¯α̸ = 0
5
Proof:
Let V = W ⊗C be the complexiﬁcation of W.
From Proposition 1,
Ω= α + β for decomposable complex 3-forms. Since Ωis real, and α, β are unique
up to ordering, complex conjugation must preserve the pair and there are only two
possibilities: either α and β are both real or β = ¯α.
To decide which holds, recall that the deﬁnition of α and β in the proof of the
proposition was
Ω+ λ(Ω)−3/2K∗
ΩΩ
=
2α
Ω−λ(Ω)−3/2K∗
ΩΩ
=
2β
Thus if λ(Ω) > 0, λ(Ω)1/2 is real and α and β are real, and if λ(Ω) < 0, the square
root is imaginary and α and β are complex conjugate.
✷
We deduce from Proposition 2 that if Ωis real and λ(Ω) > 0, then it lies in the
GL(W) orbit of
ϕ = θ1 ∧θ2 ∧θ3 + θ4 ∧θ5 ∧θ6
for a basis θ1, . . . , θ6 of W ∗, and if λ(Ω) < 0 in the orbit of
ϕ = α + ¯α,
α = (θ1 + iθ2) ∧(θ3 + iθ4) ∧(θ5 + iθ6)
(8)
Thus the 20-dimensional real vector space Λ3W ∗contains an invariant quartic hyper-
surface λ(Ω) = 0 which divides Λ3W ∗into two open sets: λ(Ω) > 0 and λ(Ω) < 0.
The identity component of the stabilizer of a 3-form lying in the former is conjugate
to SL(3, R) × SL(3, R) and in the latter to SL(3, C).
Choose now an orientation on W: this is a class of bases for the one-dimensional
vector space Λ6W ∗. We then have a distinguished ordering of α and β or α and ¯α,
by the condition that α ∧β or iα ∧¯α lies in the orientation class.
Deﬁnition 2 Let W be oriented and Ω∈Λ3W ∗be such that λ(Ω)̸ = 0. Then, writing
Ωin terms of decomposables ordered by the orientation, we deﬁne ˆΩ∈Λ3W ∗by
• if λ(Ω) > 0, and Ω= α + β then ˆΩ= α −β
• if λ(Ω) < 0, and Ω= α + ¯α then ˆΩ= i(¯α −α).
Note that ˆˆΩ= −Ωin both cases. The complementary 3-form ˆΩhas the deﬁning
property that if λ(Ω) > 0 then Ω+ ˆΩis decomposable and if λ(Ω) < 0, the complex
form Ω+ iˆΩis decomposable.
6
In this paper we shall be mainly concerned with the open set
U = {Ω∈Λ6W ∗: λ(Ω) < 0}
As we have seen, the stabilizer of Ω∈U is conjugate to SL(3, C) so U is just the
homogeneous space GL+(6, R)/SL(3, C). This is the space of complex structures on
R6 together with a complex-linear 3-form. Here it appears, exceptionally, not as a
homogeneous space but as an open set in a vector space. In concrete terms, the real
3-form Ωdetermines the structure of a complex vector space with a complex 3-form
on the real vector space W as follows.
From (7) we have K2
Ω= λ(Ω)1 so if λ(Ω) < 0, we deﬁne the complex structure IΩon
W by
IΩ=
1
p
−λ(Ω)
KΩ
(9)
The real 3-form Ωis then the real part of the complex form of type (3, 0)
Ωc = Ω+ iˆΩ
(10)
We also have
Ω∧ˆΩ= 2
p
−λ(Ω)
(11)
These statements can be proved simply by checking for ϕ in (8) since U is an orbit.
We have described here the linear algebra of 3-forms in 6 dimensions. It will be useful
also to describe the same objects in symplectic terms, which we shall do next.

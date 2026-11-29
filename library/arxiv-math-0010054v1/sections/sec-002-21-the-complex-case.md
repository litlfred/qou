---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-002-21-the-complex-case
section_title: "The complex case"
section_number: 2.1
pages: 3-5
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
The complex case
Let V be a 6-dimensional complex vector space and Λ3V ∗the 20-dimensional vector
space of alternating multilinear 3-forms on V . Take Ω∈Λ3V ∗and v ∈V and the
interior product ι(v)Ω∈Λ2V ∗. Then ι(v)Ω∧Ω∈Λ5V ∗. On the other hand, the
natural exterior product pairing V ∗⊗Λ5V ∗→Λ6V ∗provides an isomorphism
A : Λ5V ∗∼= V ⊗Λ6V ∗
and using this we deﬁne a linear transformation KΩ: V →V ⊗Λ6V ∗by
KΩ(v) = A(ι(v)Ω∧Ω)
(1)
Deﬁnition 1 Deﬁne λ(Ω) ∈(Λ6V ∗)2 by
λ(Ω) = 1
6 tr K2
Ω
Using λ(Ω) we have the following characterization of “non-degenerate” elements in
Λ3V ∗:
3
Proposition 1 For Ω∈Λ3V ∗, λ(Ω)̸ = 0 if and only if Ω= α + β where α, β are
decomposable and α ∧β̸ = 0. The 3-forms α, β are unique up to ordering.
Proof:
Let v1, . . . , v6 be a basis of V and θ1, . . . , θ6 ∈V ∗the dual basis. Take
ϕ = θ1 ∧θ2 ∧θ3 + θ4 ∧θ5 ∧θ6.
Let ǫ = θ1 ∧. . . ∧θ6 be the associated basis vector for Λ6V ∗. We ﬁnd easily that
Kϕvi = viǫ
(i = 1, 2, 3),
Kϕvi = −viǫ
(i = 4, 5, 6),
(2)
and
λ(ϕ) = ǫ2
(3)
Now if Ω= α+β where α, β are decomposable then α = ξ1∧ξ2∧ξ3 and β = η1∧η2∧η3
and the condition α ∧β̸ = 0 implies that {ξ1, ξ2, ξ3, η1, η2, η3} forms a basis for V ∗.
Thus by an element of GL(V ), Ωcan be transformed to ϕ. Since λ(ϕ) is non-zero
from (3), so is λ(Ω).
If we transform ϕ by Kϕ we ﬁnd
K∗
ϕϕ = (θ1 ∧θ2 ∧θ3 −θ4 ∧θ5 ∧θ6)ǫ3
and so
K∗
ϕϕ + ǫ3ϕ = 2(θ1 ∧θ2 ∧θ3)ǫ3
Thus we see that K∗
ϕϕ + λ(ϕ)3/2ϕ ∈Λ3V ∗⊗(Λ6V ∗)3 is decomposable, for each choice
of square root of λ(ϕ). Moreover, we have
K∗
ϕϕ ∧ϕ = 2ǫ4 = 2λ(ϕ)2
(4)
Let G ⊂GL(V ) be the stabilizer of ϕ. Each element of G commutes with Kϕ and
so preserves or interchanges the two subspaces spanned by v1, v2, v3 and v4, v5, v6
respectively. The identity component G0 preserves them, and the nonvanishing 3-
forms θ1 ∧θ2 ∧θ3 and θ4 ∧θ5 ∧θ6 deﬁned on them, and so is isomorphic to a subgroup
of SL(3, C) × SL(3, C). Thus
dim G0 ≤dim(SL(3, C) × SL(3, C)) = 16.
But dim GL(V ) = 36 so the dimension of the orbit is at least 36 −16 = 20.
Since dim Λ3V ∗= 20, the orbit is open and the stabilizer must actually be equal
to SL(3, C) × SL(3, C).
4
For the converse, note that the algebraic condition (4) and the decomposability of
K∗
ΩΩ+ λ(Ω)3/2Ωhold on the open orbit and therefore hold everywhere.
Thus in
general we have decomposable (possibly zero) forms α, β ∈Λ3V ∗with
λ(Ω)3/2Ω+ K∗
ΩΩ
=
2λ(Ω)3/2α
λ(Ω)3/2Ω−K∗
ΩΩ
=
2λ(Ω)3/2β
and so if λ(Ω)̸ = 0
Ω= α + β,
K∗
ΩΩ= λ(Ω)3/2(α −β)
(5)
From (4), K∗
ΩΩ∧Ω= 2λ(Ω)2̸ = 0 but also from (5)
K∗
ΩΩ∧Ω= 2λ(Ω)3/2α ∧β
so α ∧β̸ = 0 as required.
By construction, α and β are unique given the choice of square root of λ(Ω).
✷
Remark:
The proposition tells us that the open set λ(Ω)̸ = 0 is the orbit of the
3-form ϕ = θ1 ∧θ2 ∧θ3 + θ4 ∧θ5 ∧θ6 under the action of GL(V ). We can therefore
deduce properties of Ωfrom those of ϕ. For example, from (2) and (3) it follows that
tr KΩ
=
0
(6)
K2
Ω
=
λ(Ω)1
(7)

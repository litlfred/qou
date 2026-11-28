---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-010-41-lorentzian-self-duality
section_title: "Lorentzian self-duality"
section_number: 4.1
pages: 14-16
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Lorentzian self-duality
We point out here how the geometry of 3-forms in six dimensions can be interpreted
in the presence of a Lorentzian metric. This will shed some light on the nonlinear
map Ω7→ˆΩand also explain the setting for a nonlinear equation of some current
interest in theoretical physics.
Suppose then that the 6-dimensional real vector space W has a metric of signature
(5, 1). The Hodge star operator
∗: Λ3W ∗→Λ3W ∗
is deﬁned by the basic property
α ∧∗β = (α, β)ǫ
(21)
where ǫ ∈Λ6W ∗is the volume form.
Example:
If e0, e1, . . . , e5 is an orthogonal basis of W ∗with (e0, e0) = −1 and
(ei, ei) = 1 for 1 ≤i ≤5, then with ǫ = e0 ∧e1 ∧. . . ∧e5, we have
∗e0 ∧e1 ∧e2
=
−e3 ∧e4 ∧e5
∗e3 ∧e4 ∧e5
=
−e0 ∧e1 ∧e2
14
The star operator just deﬁned has the property ∗2 = 1 and we can decompose Λ3W ∗
into the ±1 eigenspaces of ∗– the self-dual and anti-self-dual 3-forms:
Λ3W ∗= Λ+ ⊕Λ−
If β = θ1 ∧θ2 ∧θ3 is a non-zero decomposable 3-form, let ϕ1, ϕ2, ϕ3 be a basis for the
3-dimensional space orthogonal to that spanned by θ1, θ2, θ3. Then from the deﬁnition
of the Hodge star (21), we see that α ∧∗β = 0 for any 3-form α of the form ϕi ∧ρ.
This means that ∗β is a multiple of ϕ1 ∧ϕ2 ∧ϕ3. Thus, as in the example above,
the Hodge star takes decomposable 3-forms to decomposable 3-forms. Geometrically
it transforms a volume form on a 3-dimensional subspace to a volume form on the
orthogonal space.
If β (real or complex) is decomposable and ∗β = β then the space spanned by θ1, θ2, θ3
is orthogonal to itself and hence isotropic.
We see next that real self-dual 3-forms lie on one side of the hypersurface λ(Ω) = 0:
Proposition 8 Let Ω∈Λ3W ∗be self-dual then λ(Ω) ≥0 and if λ(Ω) > 0 then
Ω= α + ∗α where α ∈Λ3W ∗is decomposable.
Proof:
Suppose λ(Ω) < 0, then from Proposition 1, Ω= α + ¯α with α = θ1 ∧θ2 ∧θ3
and θi complex. These span the (1, 0) forms for the complex structure IΩ. Since ∗
is linear and α, ¯α are unique up to ordering, the self-duality condition implies that
either
∗α = α
or
∗α = ¯α.
In the ﬁrst case, the space of (1, 0) forms is isotropic, so we have a pseudo-hermitian
metric. This must have real signature of the form (2k, 6 −2k) and not (5, 1).
In the second case the θi are orthogonal to the ¯θj so the metric is of type (2, 0)+(0, 2)
and so the signature must be (3, 3) and not (5, 1).
We conclude that λ(Ω) > 0 and from Proposition 1, Ω= α + β for real decomposable
forms α, β. Since ∗Ω= Ωwe must have either ∗α = α and ∗β = β or ∗α = β. The
ﬁrst implies that there is a real isotropic 3-dimensional subspace which is impossible
in signature (5, 1) so the second condition holds, as required.
Note that since α ∧β̸ = 0, the two 3-dimensional subspaces of W determined by α
and β span W. Since they are orthogonal, one must have signature (2, 1) and the
other (3, 0).
✷
Remark:
We see from the proposition that Ω= α + ∗α where α and ∗α are
decomposable. The signature of the two 3-dimensional subspaces gives us a means of
15
distinguishing α and ∗α and hence an ordering. The formula (21) tells us that
α ∧∗α = (α, α)ǫ
so if the metric on the 3-dimensional subspace of W determined by α is of signature
(2, 1) (or equivalently (α, α) > 0) then this is the ordering determined as in Section
2 by the orientation.
Since for a self-dual form λ(Ω) > 0, and Ω= α + ∗α, by the deﬁnition of the map
Ω7→ˆΩwe have
ˆΩ= α −∗α
hence
Proposition 9 If Ωis self-dual ˆΩis anti-self-dual.
Thus Ω7→ˆΩis a nonlinear map from an open set of the space Λ+ to Λ−. We deﬁne
in this case
φ(Ω) =
p
λ(Ω)
to be the positive square root.

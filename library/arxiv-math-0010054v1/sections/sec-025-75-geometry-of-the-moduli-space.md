---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-025-75-geometry-of-the-moduli-space
section_title: "Geometry of the moduli space"
section_number: 7.5
pages: 36-37
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Geometry of the moduli space
The natural diﬀerential geometry on the moduli space is again determined by the
critical value of our functional Φ. From (32) we have the function
Φ([Ω]) = 1
6
Z
M
Ω∧∗Ω= 1
6([Ω] ∪[∗Ω])(M)
on the open set U ⊂H3(M, R) parametrizing the G2-structures. We have, by analogy
with (17)
Proposition 22 Let M be an irreducible G2-manifold, and U ⊂H3(M, R) a local
moduli space.
Then the Hessian of the function Φ([Ω]) deﬁnes a metric on U of
signature (1, b3 −1).
Proof:
From (18) the metric is a positive multiple of
Z
M
DΘ( ˙Ω) ∧˙Ω
where ˙Ωis an inﬁnitesimal deformation of a G2 structure, and from (20) this is
Z
M
4
3∗π1( ˙Ω) + ∗π7( ˙Ω) −∗π27( ˙Ω)

∧˙Ω
Both ˙Ωand DΘ( ˙Ω) are closed, so we can replace ˙Ωby its harmonic representative
α. But π7α deﬁnes a harmonic 1-form and since the Ricci tensor is zero for a G2-
manifold, any harmonic 1-form is covariant constant by Bochner’s theorem. Thus
irreducibility implies that the harmonic 3-forms decompose as a 1-dimensional space
of multiples of Ωand its b3 −1-dimensional orthogonal space which is the image of
π27. Then
([α], [α]) = 4
3
Z
M
∥π1α∥2 −
Z
M
∥π27α∥2
as required.
✷
Remark:
Note that ∗identiﬁes Λ3W ∗and Λ4W ∗as G2 representation spaces, and
consequently the orbit of the 4-form ∗Ωunder GL(7, R) is also open. We could there-
fore rederive the characterization of G2-manifolds through an invariant functional on
4-forms instead of 3-forms. One approach to this is symplectic: we ﬁx ǫ ∈Λ7W ∗, and
identify Λ4W ∗∼= (Λ3W ∗)∗via the natural pairing. Then the product
Λ3W ∗× Λ4W ∗∼= T ∗(Λ3W ∗)
36
and Proposition 18 tells us that the set of pairs (Ω, ∗Ω) ∈Λ3W ∗×Λ4W ∗is the graph
of the derivative of the function 18φ/7 on Λ3W ∗and so is Lagrangian. Identifying
Λ3W ∗× Λ4W ∗the other way round with T ∗(Λ4W ∗), this submanifold is also the
graph of the derivative of a function ψ on Λ4W ∗, which is the Legendre transform of
18φ/7. Since φ is homogeneous of degree 7/3 in xi, it follows that ξi is homogeneous
of degree 4/3. Thus xi = ∂ψ/∂ξi is homogeneous of degree 3/4 and ψ of degree 7/4
in ξi. In particular since 6φ = Ω∧∗Ω, we have
6φ(Ω) =
X
i
xiξi =
X
i
ξi
∂ψ
∂ξi
= 7
4ψ(∗Ω)
and so the functional Φ on the 3-forms Ωcan be replaced by the functional
Ψ(Θ) = 7
24
Z
M
ψ(Θ)
on the 4-form Θ = ∗Ω.
The precise algebraic form of ψ(Θ) is as follows. For Θ ∈Λ4W ∗, given v, w ∈W, we
have ι(v)ι(w)Θ ∈Λ2W ∗. The map v ∧w 7→ι(v)ι(w)Θ deﬁnes a linear map
CΘ : Λ2W →Λ2W ∗.
The determinant of CΘ is a vector in L2 where L is the top exterior power of Λ2W ∗.
The highest exterior power of Λ2V for any vector space V of dimension n is canonically
isomorphic to (ΛnV )n−1 so in our case det CΘ is a well-deﬁned element of
(Λ7W ∗)12
and det C1/12
Θ
is a volume form, which will give an invariant integrand. A calculation
using the standard forms ϕ and ∗ϕ shows that ψ is in fact a nonzero multiple of
det C1/12
Θ
.

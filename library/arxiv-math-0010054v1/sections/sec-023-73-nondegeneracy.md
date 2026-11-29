---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-023-73-nondegeneracy
section_title: "Nondegeneracy"
section_number: 7.3
pages: 33-35
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Nondegeneracy
We now prove, just as in the 6-dimensional case, that at a G2 manifold, the functional
Φ has formally a Morse-Bott critical point. The argument is from one point of view
like the proof of the ∂¯∂-lemma for K¨ahler manifolds, but is also in essence the proof
of Proposition 3.3.2 in Joyce’s paper [7].
Proposition 21 Let M be a compact 7-manifold with a closed 3-form Ωwhich deﬁnes
a G2-structure. Then the Hessian of the functional Φ at Ωis nondegenerate transverse
to the action of Diﬀ(M) at Ω.
Proof:
The tangent space of the orbit of Diﬀ(M) in the closed 3-forms consists of
the forms LXΩ= d(ι(X)Ω) where X is a vector ﬁeld. The map X 7→ι(X)Ωembeds
33
the tangent bundle in Λ2T ∗as a subbundle µ (in the notation of [13]) and we have a
G2-invariant decomposition
Λ2T ∗∼= µ ⊕g
where g is the 14-dimensional adjoint bundle of the G2 structure. Thus the tangent
space of the orbit consists of 3-forms dχ where χ is a section of µ. Deﬁning J :
Λ3T ∗→Λ4T ∗by
J(α) = 4
3∗π1(α) + ∗π7(α) −∗π27(α)
(36)
from (20) we need to show that if dJdψ = 0 then dψ = dχ for χ ∈C∞(µ). By
the diﬀeomorphism invariance of the functional any ψ ∈C∞(µ) already satisﬁes
dJ(dψ) = 0, so we need only restrict ourselves to ψ ∈C∞(g). We use the natural
metric deﬁned by the G2 structure, so that nondegeneracy in directions orthogonal
to the Diﬀ(M)-orbits is the Morse-Bott condition. This means we must prove that if
dJ(dψ) = 0 and πµd∗dψ = 0 then dψ = 0, where πµ is the orthogonal projection onto
the subbundle µ ⊂Λ2T ∗.
Assume we are given ψ ∈C∞(g) and πµd∗dψ = 0. Using the Green’s operator for the
Hodge Laplacian we write
ψ = H(ψ) + dGd∗ψ + d∗Gdψ
so that
dψ = dd∗Gdψ = dGd∗ψ
By assumption πµd∗dψ = 0, so d∗dµ ∈C∞(g). The Hodge Laplacian, and conse-
quently also its Green’s operator, commutes with orthogonal projections given by
reduction of holonomy (see [1] 1.141 for example). So Gd∗dψ ∈C∞(g) and dψ = dχ
where
χ = Gd∗dψ ∈C∞(g)
(37)
and in particular d∗χ = 0.
Now (as in [7]), since χ ∈C∞(g) and G2 acts as the irreducible 7-dimensional repre-
sentation on Λ6T ∗, we have χ ∧∗Ω= 0. Thus dχ ∧∗Ω= 0 ∈C∞(Λ7T ∗) since ∗Ωis
closed, and this means that
π1dχ = 0
(38)
Another algebraic property of χ ∈C∞(g) (again see [7]) is
∗χ = −χ ∧Ω
so d∗χ = 0 implies dχ ∧Ω= 0 ∈C∞(Λ6T ∗) since Ωis closed. This means that
π7dχ = 0.
(39)
34
Now suppose dJdψ = dJdχ = 0. Since π1dχ = π7dχ = 0 we see from (36) that
J(dχ) = 4 ∗dχ/3 and so
dJdχ = −d ∗dχ = 0.
But by Stokes’ theorem d ∗dχ = 0 implies dχ = dψ = 0, so we have nondegeneracy
of the critical point.
✷

---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-015-52-nondegeneracy
section_title: "Nondegeneracy"
section_number: 5.2
pages: 21-23
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Nondegeneracy
Since the functional Φ is diﬀeomorphism invariant, any critical point lies on a Diﬀ(M)-
orbit of critical points and so cannot be non-degenerate. We can ask however if it
is formally a Morse-Bott critical point i.e. if its Hessian is nondegenerate transverse
to the action of Diﬀ(M). The next proposition gives conditions under which this is
true:
Proposition 14 Let M be a compact complex 3-manifold with non-vanishing holo-
morphic 3-form Ω+ iˆΩ. Suppose M satisﬁes the ∂¯∂-lemma, then the Hessian of Φ is
nondegenerate transverse to the action of Diﬀ(M) at Ω.
(Recall that the ∂¯∂-lemma holds if each exact p-form α satisfying ∂α = 0 and ¯∂α = 0
can be written as α = ∂¯∂β for some (p −2)-form β. This is true for any K¨ahler
manifold, but also for the non-K¨ahler examples above.)
Proof:
We need the second variation of the functional
Φ(Ω) =
Z
M
φ(Ω)ǫ.
Since φ depends only on the value of Ωat a point and not its derivatives we obtain
the Hessian
δ2Φ( ˙Ω1, ˙Ω2) =
Z
M
D2φ( ˙Ω1, ˙Ω2)ǫ
21
but from the Hamiltonian interpretation we can write this as
δ2Φ( ˙Ω1, ˙Ω2) =
Z
M
DXφ( ˙Ω1) ∧˙Ω2 =
Z
M
J ˙Ω1 ∧˙Ω2
(25)
We want to study the degeneracy of the Hessian, so suppose that δ2Φ( ˙Ω1, ˙Ω2) = 0 for
˙Ω1 = dψ and all ˙Ω2 = dϕ. Then from (25)
0 =
Z
M
Jdψ ∧dϕ = −
Z
M
dJdψ ∧ϕ
by Stokes’ theorem. This holds for all 2-forms ϕ, which implies
dJdψ = 0.
Thus to prove the theorem we should deduce from this that dψ is tangent to the
Diﬀ(M) orbit through Ω.
The tangent space to the Diﬀ(M) orbit is the space spanned by LXΩfor a vector
ﬁeld X. We have
LXΩ= d(ι(X)Ω) + ι(X)dΩ
but since Ωis closed, these are the 3-forms d(ι(X)Ω). Since Ωis the real part of
a non-vanishing (3, 0) form, the 2-forms ι(X)Ωare precisely the real sections α of
Λ2,0 ⊕Λ0,2.
The theorem follows from the following lemma:
Lemma 15 Let M be a compact complex 3-manifold with non-vanishing holomorphic
3-form which satisﬁes the ∂¯∂-lemma, then dψ is tangent to the Diﬀ(M) orbit of Ωif
and only if dJdψ = 0.
Proof:
If ψ is of type (2, 0) then dψ ∈C∞(Λ3,0 ⊕Λ2,1) and then from Proposition
6, dJdψ = d(idψ) = id2ψ = 0. Thus dJdψ = 0.
Conversely, suppose dJdψ = 0. Since we have just seen this holds for all ψ of type
(2, 0)+(0, 2) assume ψ has type (1, 1). Then dψ = ∂ψ + ¯∂ψ where ∂ψ, ¯∂ψ are of type
(2, 1), (1, 2) respectively. From Proposition 6,
0 = dJdψ = id∂ψ −id¯∂ψ = 2i∂¯∂ψ.
This means that ∂dψ = ¯∂dψ = 0 and so applying the ∂¯∂-lemma to dψ we can write
dψ = i∂¯∂γ
22
for a real 1-form γ. Writing γ = θ + ¯θ where θ is of type (1, 0), we have
dψ = i∂¯∂γ = i∂¯∂(θ + ¯θ) = d(i(¯∂¯θ −∂θ))
Since i(¯∂¯θ −∂θ) is real and of type (2, 0) + (0, 2) this proves the lemma.
✷
At a formal level what we have proved here is that if we consider the invariant
functional Φ as a function on the quotient of a cohomology class by Diﬀ(M), then it
has a non-degenerate critical point at a 3-form Ωwhich deﬁnes a complex manifold
with trivial canonical bundle. We then expect that nearby cohomology classes will also
have non-degenerate critical points and that an open set in H3(M, R) will parametrize
the moduli of such complex structures, (together with holomorphic 3-forms). This is
true in all dimensions by the results of A. Todorov [15] and G. Tian [14], but we shall
give next a direct treatment in three dimensions from our variational point of view.

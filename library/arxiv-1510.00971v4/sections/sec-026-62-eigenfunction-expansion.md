---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-026-62-eigenfunction-expansion
section_title: "Eigenfunction expansion"
section_number: 6.2
pages: 49-50
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
(6.1)
λ1(k) ≤λ2(k) ≤λ3(k) ≤. . .
is the sequence of eigenvalues of the operator H(k), listed for k ∈Rn
(with their multiplicity) in a non-decreasing order.
The standard perturbation theory (e.g., [218]) implies that
each λj(k) is a continuous, piece-wise analytic function of k.
By deﬁnition, for each λj(k) the operator H has a generalized (since
it is not square-summable) Bloch eigenfunction ψ(x) with the quasi-
momentum k (i.e., ψ(x) = eik·xp(x) with a Γ-periodic function p(x)):
(6.2)
Hψ = λj(k)ψ.
The question is whether the eigenfunction ψ (and thus the correspond-
ing periodic function p) can be chosen with a nice dependence of k.
Whenever the multiplicity of the eigenvalue λj(k) stays constant near
a point k0, one can choose the Bloch eigenfunction analytically de-
pending on k. See, e.g., [245,405] for this standard fact. Whenever the
band functions collide and thus the multiplicity changes, one cannot
extend the Bloch eigenfunction even continuously w.r.t. k. However,
cutting along these thin bad sets of quasimomenta, one can establish
the following
50
PETER KUCHMENT
Lemma 6.7. (Wilcox [395]) There exists a null-set Z ⊂T∗and a
sequence ψj(k) of Bloch eigenfunctions, analytic on T∗\ Z, such that
{ψj(k)} form an orthonormal basis in L2(W) for k ∈T∗\ Z.
This immediately leads to the eigenfunction expansion of any func-
tion f(x) ∈L2(Rn) into Bloch eigenfunctions:
Theorem 6.8. ( [167], see also [269]) Let f ∈L2(Rn) and
(6.3)
UΓf(·, k) =
X
j
fj(k)ψj(·, k)
be the expansion of its Floquet transform into the basis ψj. Then
(6.4)
∥f∥2
L2 =
X
j
∥fj∥2
L2(T∗).
In other words,
Theorem 6.9. The operator H is unitarily equivalent to the orthog-
onal direct sum of operators of multiplication by piece-wise analytic
continuous scalar functions λj(k) in L2(T∗).
Somewhat weaker results were obtained earlier by Odeh and Keller
[309].

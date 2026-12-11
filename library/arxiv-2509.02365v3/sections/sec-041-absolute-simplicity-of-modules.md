---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-041-absolute-simplicity-of-modules
section_title: "Absolute simplicity of modules"
section_number: null
pages: 63-64
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
9.1. Absolute simplicity of modules
Theorem 9.1. Let (g, [v], u) be an admissible shadow coloring of a point and µ a log-meridian.
Then the Uω-module
V = Zψ
N(g, [v], u) = ΓN(a, b, µ)
is absolutely simple: every morphism f : V →V of Uω-modules is a scalar multiple of the
identity.
⌟
Proof. A simple module over an algebraically closed ﬁeld (here C) is absolutely simple by Schur’s
Lemma. We show that in most cases V is a simple Uω-module and that when this fails it is still
absolutely simple. The simplicity results are not new. Here we give an elementary direct proof.
Choose α, β with ωNα = a and ωNβ = b. The vectors
vn := ω(n−α)βv(α −n)
depend only on n mod N. They give a basis {vn | n ∈Z/NZ} with W-action
x · vn = ωα−nvn
y · vn = ωβvn−1
z · vn = ωµvn
so
K · vn = ωα−nvn
E · vn = ω1/2ωβ−µ(1 −ωα−µ+n)vn−1
F · vn = ω−β(1 −ω−α−µ+n)vn+1
Observe that
• E · vn = 0 for some n if and only if a = m−1, and
• F · vn = 0 for some n if and only if a = m.
Let W be a nonempty submodule of V . Because the action of K is always diagonalizable
W must contain some K-eigenspace span vn. If a̸ = m, then E acts invertibly and the orbit of
vn under E will span V , so W = V and V must be simple. The same argument works if F if
a̸ = m−1.
The proof now breaks into cases depending on the conjugacy class of g. If g is a diagonalizable,
nonscalar matrix, then m̸ ∈{±1} so we cannot have both a = m and a = m−1 and thus V is
simple. Now suppose g is parabolic, i.e. a non-scalar, non-diagonalizable matrix. Let ϵ ∈{±1} be
the eigenvalue of g. We claim that if (g, [v], u) is admissible then a̸ = ϵ so as above V is simple. To
prove the claim, use the parametrization of parabolic matrices in [IK14, Section 5.2] to write
g =
ϵ −xy
x2
−y2
ϵ + xy

for a nonzero vector (x, y) ∈C2, which spans [v] because g has only one eigenspace. We have
a = ϵ if and only if u is a left eigenvector of g, but the left eigenspace of g is spanned by (−y, x),
so if u = α(−y, x) then
vu = α
x
y −y
x

= 0
9. Zψ
N is a model
63
[Sut94] R. Suter, “Modules over Uq(sl2)”. doi
and the coloring is inadmissible.
Finally consider the case g is a scalar matrix. We have g = ϵI2 for ϵ = ωNµ ∈{±1} so 2µ ∈Z
and a = m. The isomorphism class of V depends only on µ mod N, so we may assume 2µ = k
or 2µ = k + N for k ∈{0, . . . , N −1} and that α = µ. Then
K · vn = ωµ−nvn
E · vn = ω1/2+β−µ(1 −ω−n)vn−1
F · vn = ω−β(1 −ωn−k)vn+1
so ker E is spanned by v0 and ker F by vk. If k = N −1 or 2N −1 then V is simple; it is the one
of the Steinberg modules denoted St or St by Suter [Sut94]. Otherwise there is a proper submodule
W spanned by v0, . . . , vk which is (k + 1)-dimensional and simple. The quotient V/W is an
(N −k −1)-dimensional simple module.
While in this case V is not simple, it is still absolutely simple. Suppose f : V →V is a
Uω-module intertwiner. In order to commute with the action of K it must be a diagonal matrix in
the basis vn. Then commuting with the action of E ensures it is a scalar matrix.

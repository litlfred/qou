---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-005-31-the-moment-map
section_title: "The moment map"
section_number: 3.1
pages: 7-9
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
The moment map
Choose a non-zero vector ǫ ∈Λ6W ∗, and consider the group of linear transformations
SL(W) ⊂GL(W) preserving ǫ.
First note that Λ3W ∗is a symplectic vector space with the symplectic form ω deﬁned
by
ω(Ω1, Ω2)ǫ = Ω1 ∧Ω2 ∈Λ6W ∗
(12)
This is invariant under the action of SL(W), which is simple, and so we have a well-
deﬁned moment map µ : Λ3W ∗→sl(W)∗where sl(W), the Lie algebra of SL(W),
is the space of trace zero endomorphisms of W. If we identify the Lie algebra sl(W)
with its dual using the bi-invariant form tr(XY ), then we can characterize the linear
transformation KΩdeﬁned in (1) as follows:
7
Proposition 3 The moment map for SL(W) acting on Λ3W ∗is given by
µ(Ω) = KΩ.
Proof:
If V is a symplectic vector space with symplectic form ω, the Lie algebra
sp(V ) of Sp(V ) is Sym2(V ∗) the space of homogeneous quadratic polynomials on V .
This is the space of Hamiltonian functions for sp(V ). Concretely, given a ∈sp(V ),
we have the corresponding function
µa(v) = ω(a(v), v)
(13)
and the moment map µ is deﬁned by
tr(µ(v)a) = µa(v)
In our case a ∈sl(W) deﬁnes ρ(a) ∈sp(Λ3W ∗) via the exterior power representation
and from (12) and (13)
µa(Ω)ǫ = ρ(a)Ω∧Ω
Using a basis w1, . . . , w6 of W and its dual basis θ1, . . . , θ6 we write
a =
X
i,j
ai
jwi ⊗θj
and then the Lie algebra action is
ρ(a)Ω=
X
i,j
ai
jθj ∧ι(wi)Ω
(14)
so that
ρ(a)Ω∧Ω=
X
i,j
ai
jθj ∧ι(wi)Ω∧Ω
(15)
But from the deﬁnition of KΩin (1),
θ ∧ι(w)Ω∧Ω= θ(KΩ(w))ǫ
for any θ ∈W ∗so from (15),
ρ(a)Ω∧Ω=
X
i,j
ai
jθj(KΩ(wi)) = tr(aKΩ)
which proves the proposition.
✷
8
Remark:
Note that λ(Ω), which (by trivializing Λ6W ∗with ǫ) is now an SL(W)-
invariant function, is just given by
λ(Ω) = 1
6 tr(µ(Ω)2)
and thus λ(Ω) has a natural symplectic interpretation. Its exceptional property is
that SL(W) acts transitively on the generic hypersurface tr(µ(Ω)2) = const. If we
ask this of a general symplectic representation we obtain a ﬁnite list of possibilities
which appears in the classiﬁcation of symplectic holonomy groups in [10]. This is the
symplectic analogue of the fact that irreducible Riemannian holonomy groups are the
compact groups which act transitively on spheres. We hope to study the analogous
special geometry associated to these other cases in subsequent papers.

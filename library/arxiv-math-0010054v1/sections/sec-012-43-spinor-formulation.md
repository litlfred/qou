---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-012-43-spinor-formulation
section_title: "Spinor formulation"
section_number: 4.3
pages: 18-19
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Spinor formulation
For self-dual forms, the function φ and the nonlinear map Ω7→ˆΩalso have a concrete
representation using 2-component spinors. We recall the special isomorphism
Spin(5, 1) ∼= SL(2, H).
The two spin representations in this signature are dual 4-dimensional complex vector
spaces S and S∗with a quaternionic structure, and then
Λ+ ∼= Sym2S∗,
Λ−∼= Sym2S
are the real 10-dimensional spaces of self-dual and anti-self-dual 3-forms. Thus a
self-dual 3-form can be interpreted as a symmetric linear map
A : S →S∗.
The quartic invariant function λ must be a multiple of the only SL(4, C) quartic
invariant of A, namely the determinant:
λ(A) = 4 det A.
We ﬁnd now the following simple expression for ˆΩ:
Proposition 12
• If A ∈Sym2S∗represents a self-dual 3-form Ωthen
ˆΩ=
√
det AA−1 ∈Sym2S.
• If B ∈Sym2S represents an anti-self-dual 3-form Ωthen
ˆΩ= −
√
det AA−1 ∈Sym2S.
Proof:
We use Proposition 11. We have the standard identity for diﬀerentiating
the determinant:
1
det Ad(det A)( ˙A) = d(log det A)( ˙A) = tr(A−1 ˙A)
and so since φ =
√
λ = 2
√
det A,
dφ( ˙A) = d(2
√
det A)( ˙A) = tr(
√
det AA−1 ˙A)
and taking tr(AB) to be the natural pairing between Sym2S and Sym2S∗we have
the result for self-dual forms. The second result follows from ˆˆΩ= −Ω.
✷
18
The isomorphism Spin(5, 1) ∼= SL(2, H) is fundamental in the twistor theory of the
4-sphere. The group SO(5, 1) acts as the conformal transformations of S4 deﬁned
by the quadric x2
0 = x2
1 + . . . + x2
5 in RP5 = P(W) and SL(2, H) as the projective
transformations of the twistor space CP3 = P(S) which commute with the real
structure. The 4-sphere parametrizes this way the real lines in CP3. Now a self-dual
3-form with λ(Ω) > 0 can be written Ω= α + ∗α where α deﬁnes a 3-dimensional
subspace of W with signature (2, 1). The corresponding plane in RP5 intersects S4
in a circle. On the other hand the quadratic form A representing Ωdeﬁnes a quadric
in CP3. This geometry comes to the fore in particular in the study of the moduli
space of charge 2 instantons [4].
Note that in the twistor interpretation, a quadratic form A with det(A)̸ = 0 deﬁnes
a nonsingular quadric in CP3. From (12) the map Ω7→ˆΩis then nothing more than
replacing a quadric by the dual quadric.

---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-033-state-sum-description-of-the-invariant-and-examp
section_title: "State-sum description of the invariant and examples"
section_number: null
pages: 46-48
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
45
25 In a more physical convention we would
instead write this as eNSD, as in [McP26].
(b) Zψ
N(L, K; ρ, µ) depends on the log-meridians as in (5.17). More abstractly, Zψ
N(L, K)
is a section of a rank N c holomorphic vector bundle over the space R(L) of decorated
representations of L, where c is the number of components of L.
⌟
Proof. (a) In Section 9.1 we show that Zψ
N is a simple model and then we can use Theorem 3.18.
(b) The ﬁrst claim is a corollary of Theorem 1(b). To view Zψ
N as a section of a bundle ﬁrst recall
the space eR(L) of log-decorated representations. Fixing a diagram D to compute L the parameters
βi and µj are local coordinates on eR(L). The matrix coeﬃcients deﬁning Zψ
N(L, K; ρ, µ) are
all holomorphic functions of these so (ρ, µ) 7→Zψ
N(L, K; ρ, µ) is a holomorphic function on
eR(L). For each decorated representation ρ of L consider the space ΛN(ρ) of functions f of the
log-meridians µi satisfying
f(µ1 + Nk1, . . . , µc + Nkc) = f(µ1, . . . , µc)
Y
i
ℓ−2ki
i
(L, ρ)
This condition is well-deﬁned because the squared longitude ℓ2
i (L, ρ) is a link invariant by
Lemma 2.24. Each ΛN(ρ) is a N c-dimensional vector space and they clearly deﬁne a holomor-
phic vector bundle over R(L). By Theorem 1(b) Zψ
N(L, K) is a section of this bundle and by the
paragraph above it is a holomorphic section.
We explain how to compute Zψ
N(L, K; ρ, µ) in practice and work out some concrete examples
in Section 6. In Section 8 we explain why Zψ
2 is closely related to the Reidemeister torsion, and
in Section 7.2 we show Zψ
N(L, K; ρ) recovers the link invariants of Kashaev [Kas95] and Akutsu,
Deguchi, and Ohtsuki [ADO92] when ρ has reducible (in particular, abelian) image.
6. State-sum description of the invariant and examples
6.1. State-sum description
Here we explain how to reduce the computation of Zψ
N(L, K; ρ, µ) to an explicit tensor contraction.
This description also leads to the state integral presentation studied in [McP26].
Recall that L is a framed oriented link and K is a component of L. Choose a diagram D of a
cut presentation of (L, K), i.e. choose a tangle diagram with one incoming and outgoing boundary
strand whose closure is L so that the open component is K. Let E be the set of internal segments
of D. We can think of points of CE as assigning a complex variable βi to each internal segment.
Assign the boundary segments of D the same parameter β0, which we think of as ﬁxed. Similarly
we assign a parameter µi to each component of D. We have not yet picked ρ: it will be determined
by the values of the βi and µj.
We deﬁne a complex-valued action functional25 β 7→SD(µ, β0|β) by taking a product of
pieces associated to elementary diagrams. We think of the action as a family of functions of the
log-segment parameters β = i 7→βi ∈CE parametrized by the choice of log-meridians µj.
We assign crossings the braiding kernel Ω±
N of matching sign:
(6.1)
β1
β2
β3
β4
Ω±
N(µ1, µ2|β1, β2, β3, β4)
6. State-sum description of the invariant and examples
46
Cups and caps correspond to argument shifts
(6.2)
β
β
β
β
β + 1 −N
β
β + N −1
β
which we could also think as being delta functions. Together these mean the rotated braidings are
assigned
β1
β2
β3
β4
Ω±
N(µ1, µ2|β1, β2, β3, β4)
(6.3)
β1
β2
β3
β4
Ω±
N(µ1, µ2|β1 + 1 −N, β2, β3 + 1 −N, β4)
(6.4)
β1
β2
β3
β4
Ω±
N(µ1, µ2|β1 + 1 −N, β2 + 1 −N, β3 + 1 −N, β4 + 1 −N)
(6.5)
Deﬁnition 6.1. Let L be a link with set of components C. Choose a diagram D of a cut presentation
of (L; K) with set of internal segments E. The rules above assign D an action functional
SD : CC × C × CE →C
of the log-meridians µi, i ∈C, boundary segment log-parameter β0, and internal segment log-
parameters βj, j ∈E.
Example 6.2. The diagram below is a cut presentation of the ﬁgure eight knot.
6. State-sum description of the invariant and examples
47
26 For boundary non-parabolic representa-
tions we expect more complicated dependence
on the log-meridian.
β6
β5
β0
β1
β2
β4
β6
β7
β3
β2
β0
Assigning variables to the segments as shown the action functional is
SD(µ, β0|β) = Ω+
N(β0, β5, β1, β6) Ω+
N(β4 + 1 −N, β1, β5 + 1 −N, β2)
× Ω−
N(β3 + 1 −N, β6, β4 + 1 −N, β7) Ω−
N(β7, β2, β0, β3)
where β = (β1, . . . , β7) and each braiding kernel has µ1 = µ2 = µ.
Now let ρ be a decorated representation of L. Choose a nonzero vector u ∈U = C2 \ {0} for
one of the regions of D and color the others according to Deﬁnition 2.8; we now have a shadow
coloring of D. If the region and segment parameters of Deﬁnition 2.11 are all nonzero, then our
coloring is admissible. If not, we can always modify ρ and/or u by a gauge transformation to an
admissible representation. This does not aﬀect the value of the invariant.
Lemma 6.3. Fix logarithms βj of the segment parameters assigned by (ρ, u), including a common
β0 for the two boundary segments of D. A state is a vector k ∈{0, . . . , N −1}E. The quantum
link invariant is given by a sum over all states:
Zψ
N(L, K; ρ, u) =
X
k∈{0,...,N−1}E
SD(µ, β0|β + k)
⌟
Proof. The matrix coeﬃcients of the linear maps assigned to crossings, cups, and caps are given by
the relevant components of SD, so taking the sum above corresponds to composing these linear
maps. The result is an endomorphism of the module assigned to the open segment (since we did
not sum over its variable) given by
F(|β0⟩) =


X
k∈{0,...,N−1}E
SD(µ, β0|β + k)

|β0⟩
Because the module is absolutely simple F is a scalar map and thus
Zψ
N(L, K; ρ, u) = ⟨F⟩=
X
k∈{0,...,N−1}E
SD(µ, β0|β + k).

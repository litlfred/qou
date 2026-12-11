---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-044-the-r₃-move
section_title: "The R₃ move"
section_number: null
pages: 66-68
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Our proof follows [MR25] but uses the language of shadow colorings and gives more detail. We
need to show that Zψ
N(R3, ρ, u, µ) is the identity map for every admissible shadow coloring (ρ, u)
and log-decoration µ = (µ1, µ2, µ3) of the diagram R3 of Figure 7f. By Lemma 2.24(a) ℓ2
i (R3) = 1
for every component, so by Lemma 5.11 Zψ
N depends only on the Nth roots ωµi of the meridian
eigenvalues, not their logarithms µi. We thus consider the N 3-fold covering space
eA3 →A(R3)
whose points are of an admissible shadow coloring (ρ, u) of R3 and a choice ωµ1, ωµ2, ωµ3 of
Nth roots. By Lemma 2.17 A(R3) is connected so it is clear that eA3 is as well.
Lemma 9.2. There is a holomorphic function Υ : eA3 →C so that
Zψ
N(R3, ˜a) = Υ(˜a) id .
⌟
Proof. Zψ
N(R3) is an endomorphism-valued function on A(R3), and by the projective uniqueness
of the braiding (Lemma 5.9) it must be a scalar. This scalar is Υ, and it is holomorphic just as in the
proof of Corollary 7.2.
It remains to show that Υ = 1 uniformly. We can show that it is a root of unity by computing
the determinant of Zψ
N. More formally, we can obtain a new model VZψ
N from Zψ
N by replacing
each module Zψ
N(χ) with its top exterior power VZψ
N(χ) and the braiding morphisms by their
induced actions on these. If we choose bases of the modules (say, by choosing logarithms of the
segment parameters) then we can compute the map
^
Zψ
N(X) :
^
Zψ
N(χ1) ⊗
^
Zψ
N(χ2) →
^
Zψ
N(χ4) ⊗
^
Zψ
N(χ3)
9. Zψ
N is a model
66
by taking the determinant of the matrix of Zψ
N(X) with respect to these bases.
The positive crossing map VZψ
N(X) is a map between complex lines. More concretely, it has a
single matrix coeﬃcient (since it is a map between 1-dimensional vector spaces) M(β) depending
on a choice of logarithms β = (β1, . . . ) of the segment parameters at the crossing. Just like
the braiding kernels Ω±
N and octahedral functions e−Ω±
N these satisfy quasi-periodicity relations.
Examining these shows that the relations for M(β) and e−NΩ±
N are the same. It therefore makes
sense to say that
(9.3)
^
Zψ
N(X, ρ, u, µ) = C(ρ, u, µ)
Iψ(X, ρ, u, µ)
−N
for some scalar-valued function C: both sides are elements of the same vector space of transforma-
tions between spaces of quasi-periodic functions. Since C is a function deﬁned on the space of
colorings of a crossing, we can think of it as a pre-model FC valued in Vect as in Section 3.5, and
we can re-write (9.3) as
^
Zψ
N = FC ⊠
Iψ−N .
Because we know that Iψ and thus
Iψ−N are models this reduces showing that VZψ
N is a model
to checking the same for FC.
To do this we compute C by taking determinants. Translating [MR25, Lemma 5.7] to our
normalization gives
^
Zψ
N(X, ρ, u) =
Iψ(X, ρ, u)
−N N N2
D2N
N
 L(ρ, u)
M(ρ, u)2
(
N
2)
so that
C(ρ, u) = N N2
D2N
N
 L(ρ, u)
M(ρ, u)2
(
N
2)
Here L and M are the generic cocycles deﬁned in Section 3.5 and DN = D(0)N = QN−1
k=1 (1 −
ωk)k is a constant. Because C is a product of generic cocycles it is one as well, so FC is a model.
Lemma 9.3. ΥN3 = 1 uniformly.
⌟
Proof. For any point ˜a ∈A3 the above computation shows
^
Zψ
N(R3, ˜a) = FC(R3, ˜a) ⊠
Iψ(R3, ˜a)
−N = id
because FC and Iψ hence (Iψ)−N are models. On the other hand we know that Zψ
N(R3) = Υ id
is a scalar endomorphism of a N 3-dimensional vector space, so
^
Zψ
N(R3, ˜a) = Υ(˜a)N3 id .
We now know that Υ is a continuous function on a connected space eA3 valued in the discrete
set of N 3th roots of unity. We conclude it is constant, and it remains only to check that the constant
is 1. Consider the shadow coloring (ρ0, u0) of D3 where each strand is assigned the decorated
matrix ((−1)N−1, (1, 1)) and u0 = (1, 0). If we choose ωµi = ω(N−1)/2 for each strand, then by
Theorem 7.7 and equation (7.7) the braiding at each crossing is the one deﬁning the colored Jones
polynomial at q = ω1/2, equivalently the Kashaev invariant. Since these satisfy the braid relation
Zψ
N(R3, ρ0, u0, (N −1)/2) is the identity map and thus Υ(ρ0, u0, ω(N−1)/2) = 1.

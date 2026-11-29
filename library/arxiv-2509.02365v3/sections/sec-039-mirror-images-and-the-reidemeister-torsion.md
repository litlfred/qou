---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-039-mirror-images-and-the-reidemeister-torsion
section_title: "Mirror images and the Reidemeister torsion"
section_number: null
pages: 60-62
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
59
Now consider the case where ρ is reducible but not necessarily diagonalizable. We may gauge-
transform ρ so that, for each meridian mj,
ρ(mj) =
e2πiµj
0
cj
e−2πiµj

Zψ
N(L, Ki; ρ, µ) is a holomorphic function of the parameters µj and cj, which are coordinates
on the reducible part of the log-decorated representation variety. Write ρ0 for the diagonal repre-
sentation obtained by setting each ck to 0. Our claim follows from showing Zψ
N(L, Ki; ρ, µ) =
Zψ
N(L, Ki; ρ0, µ) . Write ρκ for the image of ρ under a type A gauge transformation by a diagonal
matrix with entries κ, κ−1. Observe that
κ
0
0
κ−1
−1 e2πiµj
0
cj
e−2πiµj
 κ
0
0
κ−1

=
e2πiµj
0
κ2cj
e−2πiµj

so limκ→0 ρκ = ρ0. Then by continuity and gauge invariance
Zψ
N(L, Ki; ρ, µ) = Zψ
N(L, Ki; ρκ, µ) = lim
κ→0 Zψ
N(L, Ki; ρκ, µ) = Zψ
N(L, Ki; ρ0, µ) .
8. Mirror images and the Reidemeister torsion
The second main result of [McP22a] relates the geometric quantum link invariant FN of Blanchet,
Geer, Patureau-Mirand, and Reshetikhin [Bla+20] to the nonabelian Reidemeister torsion. Because
Zψ
N is a reﬁnement of FN we get a relationship with the torsion.
Deﬁnition 8.1. The mirror image (L, ρ, µ) of (L, ρ, µ) has
• L the usual mirror image of L with the opposite orientations and framings and
• ρ the induced representation of ML. In terms of a diagram we invert all the matrix colors gi
to match the orientation reversal. We use the same eigenspaces as ρ to deﬁne the decoration
of ρ, and deﬁne
• µ to be the log-decoration with µi = −µi −1.
Theorem 3. Let L be a link, K a component of L, ρ a decorated representation of ML, and µ a
choice of log-meridians for ρ. Assume that no meridian x of L has tr ρ(x) = 2 (equivalently, that
no µi is an integer) which ensures that the Reidemeister torsion τ(S3 \ L, ρ) of the complement
twisted by ρ is well-deﬁned as an element of C/(±1). Then
1
m + m−2 −2Zψ
2 (L, K; ρ, µ) Zψ
2
L, K; ρ, µ

= τ(S3 \ L, ρ)
where m = e2πiµK is the meridian eigenvalue of the component K.
⌟
Note that unlike in [McP22a, Theorem 2] there is no extra normalization factor other than the
modiﬁed dimension (m + m−1 −2)−1.
To prove this theorem we need to explain how to take the mirror image of Zψ
N. Recall that
CN is the category of weight modules for Uω. Let CN be the category of weight modules for the
algebra Ucop
ω
, which is Uω with the opposite comultiplication.
8. Mirror images and the Reidemeister torsion
60
[McP21]
C.
McPhail-Snyder,
“SL2(C)-
holonomy invariants of links”. arXiv
Deﬁnition 8.2. Deﬁne a model Z
ψ
N valued in CN by
Z
ψ
N



u
(g, [v], µ)
gu


:= Zψ
N



gu
(g, [v], µ)
u



and
Z
ψ
N




g1
g2
g1
g−1
1 g2g1
u



:= τZψ
N




g−1
1 g2g1
g1
g2
g1
u



τ
where τ(x ⊗y) = y ⊗x is the swap map.
The value of Z
ψ
N on a crossing is not a morphism of Uω-modules, but it is a morphism of
Ucop
ω
-modules, which is why it takes values in CN. To prove that Z
ψ
N is a model take the proofs for
Zψ
N and reﬂect them. The deﬁnition of Z
ψ
N makes it obvious that it computes the invariant of the
mirror image link:
Proposition 8.3. Let Z
ψ
N be the link invariant associated to Z
ψ
N. Then
Z
ψ
N(L, K; ρ, µ) = Zψ
N
L, K; ρ, µ

.
⌟
Now consider the model DN = Zψ
N ⊠Z
ψ
N, which we can think of as a SL2(C)-graded
quantum double of Zψ
N as in [McP22a, Section 6]. By Lemma 5.9 the braiding of Zψ
N is determined
up to a scalar by the outer R-matrix R and a similar result holds for Z
ψ
N [McP21, Section 4.1] and
R−1. These conditions similarly characterize the braiding of DN up to a scalar.
There is a natural way to choose this scalar. For any coloring χ of a point
DN(χ) = Zψ
N(χ) ⊠Z
ψ
N(χ) = ΓN(χ) ⊠ΓN(χ)∗
and there is a canonical vector
v(χ) =
N−1
X
n=0
|β + n⟩⊠⟨β + n| ∈DN(g, u)
in each DN(χ). It is independent of the choice of β for the same reason the coevaluation of CN is.
Lemma 8.4. The braiding of DN preserves the canonical vectors: for any crossing X,
DN(X): DN(χ1) ⊗DN(χ2) →DN(χ4) ⊗DN(χ3)
has
DN(v(χ1) ⊗v(χ2)) = v(χ4) ⊗v(χ3).
⌟
Proof. Call the colored diagram below D:
g1
g2
g1
g2
u

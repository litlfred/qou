---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-038-recovering-the-kashaevakutsu-deguchi-ohtsuki-inv
section_title: "Recovering the Kashaev–Akutsu-Deguchi-Ohtsuki invariants"
section_number: null
pages: 58-60
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Below we explain how to recover Kashaev’s quantum dilogarithm invariant [Kas95] and the ADO
invariants [ADO92] from Zψ
N(L, K; ρ, µ) in the limit where ρ is reducible (hence geometrically
trivial). For simplicity we consider only links, although there are similar results for tangles.
Deﬁnition 7.5. Let L be a (framed, oriented) link. A representation ρ : π1(ML) →SL2(C)
makes C2 a π1(ML)-module. We say ρ is reducible if C2 is reducible as a π1(ML)-module and
diagonalizable if it decomposes into two 1-dimensional submodules. A decoration of a reducible
representation is standard if it assigns every meridian the same eigenspace, which we can identify
with the ﬁxed π(ML)-submodule.
Lemma 7.6. Let ρ be a diagonalizable representation of L with a standard decoration. Then for any
diagram D of L there is an admissible shadow coloring (ρ, u) for which every crossing is pinched
and E-nilpotent.
⌟
7. The pinched limit
58
[CGP14] F. Costantino, N. Geer, and B.
Patureau-Mirand, “Quantum invariants of 3-
manifolds via link surgery presentations and
non-semi-simple categories”. arXiv doi
Proof. Because ρ is diagonalizable it assigns the same matrix gi to each arc in component i and
there is a basis v, w of C2 with giv = m−1
i v and giw = miw, where mi are the distinguished
eigenvalues. The standard decoration assigns every arc of component i the eigenspace [v] so by
deﬁnition it is pinched. Let u be the column vector dual to w with respect to the determinant
pairing on C2. Speciﬁcally, if w =
c0
c1

we set
u =

−c1
c0

It is not hard to see that giu = miu for each i. If we assign u to the topmost region of D then
every region is colored by a nonzero multiple of u so we get an E-nilpotent shadow coloring. It is
admissible because v, w is a basis, so
vu = det

v
w
̸
= 0.
Earlier we chose not to use modiﬁed dimensions to normalize Zψ
N to avoid some technical
complications. Here we do so to match the normalization of [CGP14]. We say a log-meridian µ is
renormalizable if
µ ∈

C \ 1
2Z

∪
N −1
2
+ N
2 Z

equivalently if the modiﬁed dimension
(7.8)
d(µ) :=
N
ω(N−1)(µ+ 1
2 ) + ω(N−3)(µ+ 1
2 ) + · · · + ω(1−N)(µ+ 1
2 )
is well-deﬁned. There are various ways to deﬁne modiﬁed dimensions, but they can be computed
as ratios of open Hopf links. In particular we have
d(µ) = Zψ
N(LH, K1; ρ, (N −1)/2, µ)
Zψ
N(LH, K1; ρ, µ, (N −1)/2)
=
N

µ + 1
2
	
ω
in terms of the Hopf link invariants computed in Proposition 6.7.
Theorem 7.7. Let L be a link, ρ a reducible representation with a standard decoration, and µ a
renormalizable choice of log-meridians. Let Ki be a component of L with log-meridian µi, and
deﬁne
FN(L, µ) := d(µi)Zψ
N(L, Ki; ρ, µ)
It is independent of the choice of component Ki and agrees with the invariant Nr of trivalent
C-colored graphs deﬁned by Costantino, Geer, and Patureau-Mirand [CGP14], identifying µ with
a cohomology class as in Remark 2.7. In their notation the integer parameter is r = N and our
highest weights µ correspond to their highest weights via α = 2µ −(N −1).
⌟
Proof. First assume ρ is diagonalizable. Choose a diagram (D, ρ, u) of (L, K) as in Lemma 7.6
so that the braiding matrices at every crossing are given by equation (7.7). We claim that these
agree with the action of the truncated R-matrix of [CGP14, equation (31)]. They must agree up to
a scalar by Lemma 5.9 and one can check directly that this scalar is 1 by examining the action on
the tensor product of two highest-weight vectors. Furthermore our pivotal structure agrees with
the one given in [CGP14, equation (33)], as does our modiﬁed dimension function. We conclude
that FN agrees with Nr, so in particular it is independent of the choice of component Ki.

---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-001-the-classical-sl₂ℂ-chern-simons-invariant
section_title: "The classical SL₂(ℂ) Chern-Simons invariant"
section_number: null
pages: 3-5
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
First consider a closed 3-manifold M and a representation ρ : π1(M) →SL2(C). Choose a ﬂat
sl2(C) connection θ with holonomy ρ. Denote the integral of the Chern-Simons form of θ by
S(M, θ) := −i
4
Z
M
tr[θ, dθ] + 2
3 tr[θ, θ ∧θ]
It is independent of the gauge class of θ modulo 4iπ2 and thus deﬁnes an invariant S(M, ρ) ∈
C/4iπ2Z. When ρ is suﬃciently nontrivial (say, it acts irreducibly on C2) it induces a metric g of
constant negative curvature on M. It can be shown [Yos85, Section 3] that
S(M, ρ) = Vol(M, g) + i CS(M, g)
has real part the volume of g and imaginary part the Chern-Simons invariant of the SO(3) frame-
ﬁeld of g. As such, it is natural to think of S as a complexiﬁcation of the hyperbolic volume. For
this reason it is frequently called the complex volume. S(M, ρ) can be computed in terms of an
ideal triangulation of M by a sum of dilogarithms and this deﬁnition makes sense for any ρ.
For a knot1 K in S3 the knot exterior MK = S3 \ ν(K) is the complement of an open regular
neighborhood of K. It is a 3-manifold with one torus boundary component. The Chern-Simons
integral S(MK, θ) depends not just on the holonomy ρ of the ﬂat connection θ but also on the
behavior of θ on the boundary [KK93]. To describe this dependence choose a decoration of ρ,
which is an eigenspace for the image of the peripheral subgroup under ρ. This choice determines
eigenvalues m, ℓof a meridian and longitude of K. A log-decoration (in the language of [MR25])
is a choice s of logarithms µ, λ of m, ℓ. Results of Kirk and Klassen [KK93] show that ﬁxing a
log-decoration gives a well-deﬁned invariant
S(MK, ρ, s) ∈C/2πiZ
and that S changes in a simple way when s does. In other words, for a manifold with boundary
like a knot exterior
I(K; ρ, s) := exp(S(MK, ρ, s)) ∈C×
is not simply a complex number but instead should be viewed as a section of a line bundle over the
representation variety of MK.
1. Introduction
3
[NZ85] W. D. Neumann and D. Zagier, “Vol-
umes of hyperbolic three-manifolds”. doi
In this context it is natural to consider a modiﬁcation of S by an elementary function ψ(ρ, s) :=
2πiµλ. We can think of ψ as a Dehn ﬁlling correction term. If ρ admits a (p, q) Dehn ﬁlling with
pµ + qλ = 2πi then up to normalization ψ(ρ, s) is the complex length (length plus i times torsion)
of the geodesic core of the added solid torus, so the value of S + ψ is the complex Chern-Simons
invariant of the ﬁlled manifold. More generally S + ψ is a holomorphic function on Dehn surgery
space (in fact, on the entire character variety) and is up to normalization the function denoted f
in [NZ85, Theorem 2] and F in [Yos85, Theorem 2]. Furthermore S + ψ depends only on the
log-meridian µ and not the log-longitude. For this (and other) reasons it is the natural way for
us to normalize the Chern-Simons invariant of a knot exterior, so we work with the ψ-shifted
Chern-Simons invariant
Iψ(K, ρ, µ) := exp(S(MK, ρ, s) + ψ(ρ, s)) ∈C×.
Here is a more detailed description of the line bundle mentioned above. Let σ : π1(T 2) →
SL2(C) be a representation of the torus fundamental group. Fixing a meridian-longitude pair
(m, l) a decoration is a common eigenspace of σ(m) and σ(l), which deﬁnes preferred eigenvalues
m, ℓ. The set of quasi-periodic functions
(1.1)
f :

µ ∈C

 e2πiµ = m
	
→C such that f(µ + 1) = ℓ2f(µ)
is a one-dimensional complex vector space E(σ) and together these give a line bundle E →R
T 2
over the decorated representation variety of the torus. We can use the framing and orientation
of K to ﬁx an identiﬁcation φ between ∂MK and T 2 and we deﬁne Iψ(∂MK) to be φ∗E. It is
straightforward to show that the map µ 7→Iψ(K, ρ, µ) satisﬁes the quasi-periodicity condition
(1.1), which means ρ 7→Iψ(K, ρ) is a section of the pullback bundle r∗Iψ(∂MK):
(1.2)
Iψ(∂MK)
R(MK)
R(∂MK)
r
Iψ(K)
This behaviour is expected from the point of view of topological quantum ﬁeld theory. A theory
F deﬁned on a cobordism category of manifolds (without a choice of representation) assigns
• complex numbers F(M) to closed 3-manifolds,
• vector spaces F(Σ) to surfaces, and
• vectors to manifolds with boundary. In particular for a knot exterior F(MK) ∈F(∂MK) ∼=
F(T 2).
A geometric theory like Iψ additionally depends on a choice of (decorated) representation ρ, so it
assigns
• functions Iψ(M) : R(M) →C on the decorated representation variety to closed 3-
manifolds,
• line bundles Iψ(Σ) →R(Σ) over the decorated representation variety to surfaces, and
• sections of line bundles to manifolds with boundary. These are pullbacks of the boundary
line bundles along restriction maps as in (1.2).
In this case Iψ is an invertible, classical ﬁeld theory, so its values on surfaces are line bundles. One
could more generally consider quantum invariants taking values in higher-rank vector bundles,
and Zψ
N is such an invariant.
1. Introduction
4
[Neu04] W. D. Neumann, “Extended Bloch
group and the Cheeger-Chern-Simons class”.
arXiv doi
[Mar12] J. Marché, “Geometric interpretation
of simplicial formulas for the Chern-Simons
invariant”. arXiv doi
[EM26]
J.
Ellegaard
Andersen
and
S.
Marzioni, “The genus one complex quantum
Chern–Simons representation of the mapping
class group”. arXiv doi
[RT91] N. Reshetikhin and V. G. Turaev, “In-
variants of 3-manifolds via link polynomials
and quantum groups”. doi
[CGP14] F. Costantino, N. Geer, and B.
Patureau-Mirand, “Quantum invariants of 3-
manifolds via link surgery presentations and
non-semi-simple categories”. arXiv doi
[Bla+16] C. Blanchet, F. Costantino, N. Geer,
and B. Patureau-Mirand, “Non-semi-simple
TQFTs, Reidemeister torsion and Kashaev’s in-
variants”. arXiv doi

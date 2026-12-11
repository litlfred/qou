---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-002-the-quantum-invariant
section_title: "The quantum invariant"
section_number: null
pages: 5-6
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Our main result is the deﬁnition of a new family Zψ
N of tangle invariants that we interpret as
a quantization of Iψ. The quantization parameter is an integer N ≥2 which corresponds to
ℏ= 2πi/N and q = e2πi/N. Here we describe properties of the associated knot invariants Zψ
N to
avoid technicalities involving vanishing quantum dimensions.
Zψ
N assigns an oriented framed knot K and a decorated representation ρ : π1(MK) →SL2(C)
a function
µ 7→Zψ
N(K; ρ, µ)
on the set of log-meridians of ρ. This function satisﬁes a similar quasi-periodicity condition
(1.3)
Zψ
N(K; ρ, µ + N) = ℓ−2Zψ
N(K; ρ, µ)
but now the period is N so Zψ
N(K; ρ) is determined by its values on N log-meridians µ, µ +
1, . . . , µ + N −1. In other words, there is an analogous rank N vector bundle Zψ
N
T 2
over
R
T 2
and Zψ
N(K) deﬁnes a section of the pullback of this bundle to R(K) = R(MK):
Zψ
N(∂MK)
R(MK)
R(∂MK)
r
Zψ
N(K)
The vector bundle Zψ
N
T 2
is closely related to the line bundle IψT 2
and this behaviour makes
it natural to interpret Zψ
N as a quantization of Iψ.
There are other, more concrete reasons for this interpretation. In order to compute Iψ(K; ρ, µ)
in practice one cuts MK into pieces (say, via an ideal triangulation) and computes the Chern-Simons
invariant of each piece. The invariants of the pieces depend on additional choices of local data
that have to be made coherently, for example a choice of ﬂattening [Neu04] of the triangulation.
These ﬂattenings can be viewed in terms of explicit boundary conditions for ﬂat connections on
the tetrahedra [Mar12]. In Section 4 we describe a more convenient way to do this for octahedral
decompositions. Zψ
N(K, ρ, µ) is deﬁned using pieces depending on local boundary conditions
directly analogous to those for Iψ. Where Iψ uses classical dilogarithms Zψ
N uses quantum
dilogarithms.
These are algebraic, formal reasons to view Zψ
N as a quantization of Iψ. A more physical claim
is that Zψ
N is a mathematical realization of quantum Chern-Simons theory with complex gauge
group SL2(C). We do not show this here, but we view our results as a precise conjecture about the
properties of such a quantization. In this direction we note that the state space of the torus under
geometric quantization of complex Chern-Simons theory [EM26] involves spaces of quasi-periodic
functions. This observation inspired our description of Iψ and Zψ
N in terms of spaces of such
functions. It would be interesting to study this geometric quantization in more detail for knot
complements and compare the results to Zψ
N.
In this paper we deﬁne Zψ
N only for link and tangle exteriors, not general 3-manifolds. Using
the surgery construction [RT91] it should be possible to extend Zψ
N to a 3-manifold invariant and
more generally a TQFT for manifolds equipped with SL2(C) representations. This requires dealing
with several technical issues, many of which have already been resolved by Blanchet, Costantino,
Geer, and Patureau-Mirand [CGP14; Bla+16]. We expect to recover their TQFT from Zψ
N in the
limit where the representation ρ is diagonal, as is already known to occur for link invariants
(Section 7.2).
1. Introduction
5
[Mur+02] H. Murakami, J. Murakami, M.
Okamoto, T. Takata, and Y. Yokota, “Kashaev’s
conjecture and the Chern-Simons invariants of
knots and links”. arXiv doi
[McP26] C. McPhail-Snyder, State integrals for
the quantized SL2(C) Chern-Simons invariant.
arXiv
[RT90] N. Y. Reshetikhin and V. G. Turaev, “Rib-
bon graphs and their invariants derived from
quantum groups”. doi
[DKP91] C. De Concini, V. G. Kac, and C. Pro-
cesi, “Representations of quantum groups at
roots of 1”
[KR04] R. Kashaev and N. Reshetikhin, “Braid-
ing for the quantum gl2 at roots of unity”. arXiv
doi
[KR05] R. Kashaev and N. Reshetikhin, “Invari-
ants of tangles with ﬂat connections in their
complements”. arXiv doi

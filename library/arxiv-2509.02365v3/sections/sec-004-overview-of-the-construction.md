---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-004-overview-of-the-construction
section_title: "Overview of the construction"
section_number: null
pages: 6-8
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
We deﬁne Zψ
N using a geometric variant of the Reshetikhin-Turaev construction [RT90] due to
Kashaev and Reshetikhin. The representation theory of Uω(sl2) is key to this construction but we
focus here on the connections to Chern-Simons theory. To read this paper it suﬃces to understand
some basic facts about categories of modules over Hopf algebras and the statements of some
theorems in [MR25]. These are given in Section 5.1.
At a root of unity ω the quantum group Uω(sl2) has a family of modules parametrized by an
algebraic group SL2(C)∗closely related to SL2(C) [DKP91]. Kashaev and Reshetikhin [KR04]
showed how to deﬁne braidings for these modules and interpreted the geometric parametrization
in terms of ﬂat sl2 connections on the tangle complement [KR05]. This gives invariants of tangles
with SL2(C)-representations. Blanchet, Geer, Patureau-Mirand, and Reshetikhin [Bla+20] used
the Kashaev-Reshetikhin construction [KR05] to deﬁne link invariants FN similar to Zψ
N, but there
are a number of unresolved technical issues in their work. Most importantly:
1. there are no explicit formulas for the braidings, which makes it diﬃcult to compute FN in
practice, and
1. Introduction
6
[McP22b] C. McPhail-Snyder, Hyperbolic struc-
tures on link complements, octahedral decomposi-
tions, and quantum sl2. arXiv
[McP25] C. McPhail-Snyder, “Octahedral coor-
dinates from the Wirtinger presentation”. arXiv
doi
2 The main problem is that the octahedral coor-
dinates are only deﬁned away from certain sin-
gular conﬁgurations which need to be avoided.
It is much easier to work with Wirtinger pre-
sentations that are always well-deﬁned and de-
termine the octahedral parameters from these.
The approach used here avoids the generic
biquandle factorizations of Blanchet, Geer,
Patureau-Mirand, and Reshetikhin [Bla+20].
[Tur10] V. Turaev, Homotopy quantum ﬁeld the-
ory. With appendices by Michael Müger and
Alexis Virelizier. doi
[SV23] K. Sözer and A. Virelizier, “Monoidal
categories graded by crossed modules and 3-
dimensional HQFTs”. arXiv doi
[Zic16] C. K. Zickert, “Ptolemy coordinates,
Dehn invariant and the A-polynomial”. arXiv
doi
[GTZ15] S. Garoufalidis, D. P. Thurston,
and C. K. Zickert, “The complex volume
of SL(n, C)-representations of 3-manifolds”.
arXiv doi
[GS24] A. Goncharov and L. Shen, Quantum
geometry of moduli spaces of local systems and
representation theory. arXiv
2. the braidings, hence FN are only well-deﬁned up to a N 2th root of unity.
The second is particularly signiﬁcant because the surgery TQFT construction [RT91] requires a
sum over link invariants and this sum is not well-deﬁned if its terms have indeterminate phases.
Recent work of the author and Reshetikhin [MR25] solves both of these problems. The key
idea is to use a nonstandard presentation of Uω(sl2) inspired by cluster algebras. This gives a
parametrization of Uω(sl2)-modules using octahedral coordinates closely related to hyperbolic
geometry [McP22b]. Our presentation gives recurrences for the matrix coeﬃcients of the braiding
that one can solve explicitly. Using the octahedral coordinates it is natural to express the matrix
coeﬃcients in terms of quantum dilogarithms. Via an analogy with the classical Chern-Simons
invariant we prove that this braiding satisﬁes the braid relation exactly, with no phase ambiguity.
The earlier paper [MR25] focuses on the representation theory underlying this construction
and the relevant geometric braiding. This paper focuses on the still-nontrivial problem of turning
this braiding into a tangle invariant. Our goal is to explain how to understand the algebraic methods
of [MR25] in terms of Chern-Simons theory and hyperbolic geometry. In the process we use an
improved procedure [McP25] for determining the octahedral coordinates, which makes it much
easier to handle a number of technical issues.2 Another diﬃculty in [MR25] is keeping track
of log-colorings and log-longitudes of tangle diagrams. Here we use a diﬀerent description of
the Uω(sl2)-modules assigned to points that allows us to either eliminate the log-parameters or
incorporate them into a choice of basis. To do this we use the natural action of the Weyl algebra on
spaces of quasi-periodic functions, a version of the Schrödinger representation.
Our methods are closely related to Turaev’s homotopy quantum ﬁeld theories [Tur10], which
produce invariants of tangles and manifolds with representations into a group G. However, our
formalism is more general:
1. We work with tangle diagrams with colors on both the segments and regions, which means
we use 2-categories and not monoidal categories.
2. Our functors are only deﬁned away from certain singular conﬁgurations, so we need to
show that these can be avoided. As part of this we consider categories of tangle diagrams,
not tangles.
3. A HQFT with target K(G, 1) produces invariants of G-colored tangles valued in scalars,
which is to say a section of a product bundle over the G-representation variety of the tangle.
Our invariants are instead sections of a (potentially nontrivial) vector bundle.
We call the extra data labeling the regions of our diagrams a shadow coloring. Shadows (the
region colors) are elements of an abelian group C2 with an action of the group SL2(C) labeling the
segments. This data is a special case of a crossed module [SV23, Section 2.2], which is a combinatorial
description of a pointed connected homotopy 2-type Bη, just as a group G is a description of the
homotopy type of its classifying space BG. Categories graded by a crossed module η were used by
Sözer and Virelizier [SV23] to deﬁne quantum invariants of manifolds equipped with maps to Bη.
Our invariants should ﬁt into this framework: we can view our results in Section 5.2 as describing
a grading of (part of) the category of Uω-modules by a crossed module. The fact that π2(MK)
vanishes for non-split knots K ought to be related to the independence of Zψ
N(K, ρ, µ) from the
choice of shadow coloring.
The octahedral coordinates are a version of the Ptolemy coordinates [Zic16; GTZ15] associated
to the octahedral decomposition of a tangle diagram. As such they are closely related to cluster
coordinates on a space P parametrizing suitably decorated SL2(C) representations of a punctured
disc. In particular shadow colorings appear to be closely related to the pinnings used by Goncharov
1. Introduction
7
and Shen [GS24] to describe the gluing of P and related moduli spaces. In addition, the natural
appearance of Schrödinger representations in the construction of Zψ
N suggests that it is related to
the quantization of P. This may provide a more systematic method to deﬁne Zψ
N and prove its
invariance.

---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-005-results
section_title: "Results"
section_number: null
pages: 8-9
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
We sketch the statements of our main results. Let N ≥2 be an integer. In Deﬁnition 3.1 we deﬁne
a 2-category T encoding tangles with decorated SL2(C) representations of their complements,
plus some additional gauge data. More precisely, T has
objects (regions of diagrams labeled with) elements of U = C2 \ {0}. These are additional gauge
data that we use to keep track of local basepoints, as explained in Section 2.3.
1-morphisms lists of oriented, colored points. A coloring is a matrix g ∈SL2(C) (the value of ρ
on the meridian) and vectors u, gu ∈U labelling the regions adjacent to the point; we think
of the point as a morphism u →gu. We also specify an eigenspace [v] of g (a decoration) and
a logarithm µ of an eigenvalue of g determined by [v].
2-morphisms oriented framed tangle diagrams up to planar isotopy (but not isotopy) colored with
similar data to the points, again subject to admissibility conditions. We call these colored
tangle diagrams.
We compose 1-morphisms by disjoint union, subject to compatibility between the region labels.
The composition of 2-morphisms is the usual composition of colored tangles. We need to work
with tangle diagrams (not tangles) because our admissibility conditions depend on a choice of
diagram. We say (Deﬁnition 2.19) that two diagrams of T are colored isotopic if the underlying
tangles are isotopic and their geometric data agree.
Because Uω(sl2) is a Hopf algebra its category of modules is monoidal. We consider a subcate-
gory CN of weight modules on which the center of Uω(sl2) acts semisimply. As for any monoidal
category we can view it as a 2-category with one object. The delooping of CN is the 2-category
BCN with
objects a single object •
1-morphisms ﬁnite-dimensional Uω(sl2) weight modules, with composition of 1-morphisms the
tensor product of modules.
2-morphisms Uω(sl2)-module intertwiners, composed as linear maps.
In Section 5 we deﬁne a 2-functor
Zψ
N : T →BCN
and show that Zψ
N(D) depends only on the colored isotopy class of the tangle diagram D, so it gives
an invariant of the underlying oriented framed tangle T, the induced log-decorated representation
of the complement of T, and some extra gauge data determined by the shadow coloring. Theorem 1
states this precisely and gives the dependence on the framing and log-meridians.
Along the way we discuss how the N = 1 case of this construction recovers the Chern-Simons
invariant Iψ of link exteriors. In the process we show (Section 4) how to deﬁne Iψ for tangles,
which to my knowledge has not been previously described in detail. This construction helps explain
our interpretation of Zψ
N as a quantization of Iψ, but it is also part of our proof that Zψ
N satisﬁes
1. Introduction
8
[McP22a] C. McPhail-Snyder, “Holonomy in-
variants of links and nonabelian Reidemeister
torsion”. arXiv doi
[BB04] S. Baseilhac and R. Benedetti, “Quan-
tum hyperbolic invariants of 3-manifolds with
PSL(2,C)-characters”. arXiv doi
[BB11] S. Baseilhac and R. Benedetti, “The
Kashaev and quantum hyperbolic link invari-
ants”. arXiv
[BB07] S. Baseilhac and R. Benedetti, “Quantum
hyperbolic geometry”. arXiv doi
3 In general when starting from the same al-
gebraic data the TV invariants are the norm-
square of the RT invariants. Baseihac-Benedetti
use the 6j symbols of the upper Borel of Uω,
so their invariant should be the same as ours,
which uses modules for the full algebra Uω.
the Reidemeister 3 move: we know for representation-theoretic reasons it satisﬁes it up to a scalar,
but checking that this scalar is 1 requires the same fact for Iψ.
Because the modules underlying Zψ
N have vanishing quantum dimension the value of Zψ
N on
any link diagram is zero. To extract nontrivial link invariants we use a standard trick: if L is a
link with distinguished component K, we choose a 1-1 tangle diagram D whose closure is L (a cut
presentation) with a coloring inducing ρ and µ. Since Zψ
N(D) is an endomorphism of an absolutely
simple module (3.17) it is a scalar times the identity, and we deﬁne Zψ
N(L, K; ρ, µ) to be this scalar.
We show (Theorem 2) that that Zψ
N(L, K; ρ, µ) is independent of the choice of cut presentation
and is gauge invariant. It does depend on the choice of component K, but we should be able to
remove this dependence using the modiﬁed dimensions of Geer, Patureau-Mirand, and Turaev
[GPT09]; we do not do this here to avoid more complicated theorem statements. We explain how
to reduce the computation of Zψ
N to a tensor contraction in Section 6 and give some examples,
including exact values for Hopf links.
In a few special cases Zψ
N recovers known link invariants. In the limit where ρ is reducible
(in particular, diagonal) we recover the invariants of Kashaev [Kas95] and Akutsu, Deguchi, and
Ohtsuki [ADO92]. When N = 2 we can use the main result of [McP22a] to show (Theorem 3)
that Zψ
2 (L, K; ρ, µ) is a reﬁnement of the ρ-twisted Reidemeister torsion. Speciﬁcally, if L is the
mirror image of L then for a certain choice of log-decorated representation ρ, µ we have
Zψ
2 (L, K; ρ, µ) Zψ
2
L, K; ρ, µ

= τ(S3 \ L, ρ)
where τ(S3 \ L, ρ) is the twisted Reidemeister torsion.

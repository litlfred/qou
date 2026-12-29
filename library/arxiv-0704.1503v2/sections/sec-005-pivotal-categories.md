---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-005-pivotal-categories
section_title: "Pivotal categories"
section_number: null
pages: 11-13
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
Pivn along with a slight modiﬁcation called Symn obtained by adding some symmetries
and some relations for degenerate cases. Essentially, Pivn will be the category of trivalent
graphs, with edges carrying both orientations and labels 1 through n −1, up to planar
isotopy.
For lack of a better place, I’ll introduce the notion of a matrix category here; given
any category C in which the Hom spaces are guaranteed to be abelian groups, we can
form a new category Mat (C), whose objects are formal ﬁnite direct sums of objects in C,
and whose morphisms are matrices of appropriate morphisms in C. Composition of mor-
phisms is just matrix multiplication (here’s where we need the abelian group structure on
Hom spaces). If the category already had direct sums, then there’s a natural isomorphism
C ∼= Mat (C).
2.1
Pivotal categories
I’ll use the formalism of pivotal categories in the following. This formalism is essentially
interchangeable with that of spiders, due to Kuperberg [24], or of planar algebras, due to
Jones [13].1
A pivotal category is a monoidal category2 C equipped with
1. a cofunctor ∗: Cop →C, called the dual,
2. a natural isomorphism τ : 1C →∗∗,
3. a natural isomorphism γ : ⊗◦(∗× ∗) →∗◦⊗op,
1These alternatives are perhaps more desirable, as the pivotal category view forces us to make a artiﬁcial
distinction between the domain and codomain of a morphism. I’ll have to keep reminding you this distinction
doesn’t matter, in what follows. On the other hand, the categorical setup allows us to more easily incorporate
the notion of direct sum.
2For our purposes, we need only consider strict monoidal categories, where, amongst other things, the
tensor product is associative on the nose, not just up to an isomorphism. The deﬁnitions given here must be
modiﬁed for non-strict monoidal categories.
6
4. an isomorphism e →e∗, where e is the neutral object for tensor product, and
5. for each object c ∈C, a ‘pairing’ morphism pc : c∗⊗c →e.
with the natural isomorphisms satisfying certain coherence conditions, and the pairing
morphisms certain axioms, all given in [2].3 The primary example of a pivotal category
is the category of representations of an involutory or ribbon Hopf algebra [2]. A pivotal
functor between two pivotal categories should intertwine the duality cofunctors, commute
with the isomorphisms e →e∗, and take pairing morphisms to pairing morphisms. It
should also intertwine the natural isomorphisms τ; that is, for a functor F : C →D, we
require τ D
F(a) = F(τ C
a ). There’s a similar condition for γ.
In the case that τ and γ are simply the identity on each object (and e = e∗), we
say the pivotal category is strict. Unfortunately, representations of a Hopf algebra do not
generally form a strict pivotal category; τ cannot be the identity. However, every pivotal
category is equivalent to a strict pivotal category [2]. We’ll take advantage of this later!
In a pivotal category with e = e∗and γ the identity (but not necessarily also τ),
the axioms satisﬁed by the natural isomorphism τ simplify to the requirements that it’s a
tensor natural transformation: τa⊗b = τa ⊗τb, and that τ ∗
a : a∗∗∗→a∗and τa∗: a∗→a∗∗∗
are inverse morphisms.4 In this same situation, the axioms for the pairing morphisms
simplify to:
1. For each object a,
=
.
(2.1.1)
2. For each morphism f : a →b,
=
.
(2.1.2)
3. For all objects a and b,
=
.
(2.1.3)
3Actually, [6] is an earlier reference for the strict case (see below), and they cite a preprint of [15] for the
full version; however, the published version of that paper ended up introducing a slightly different notion, of
‘autonomy’ for duals.
4This condition might also be stated as τ commuting with the cofunctor ∗.
7
From these, we can derive
Lemma 2.1.1. The dual of a morphism can be written in terms of the original morphism, compo-
nents of τ, and the pairing morphisms as
=
Proof.
=
using by the naturality of τ, which becomes
=
by Equation (2.1.2), and ﬁnally
=
by Equation (2.1.1).
Note that the category of matrices over a pivotal category is still pivotal, in an
essentially obvious way.

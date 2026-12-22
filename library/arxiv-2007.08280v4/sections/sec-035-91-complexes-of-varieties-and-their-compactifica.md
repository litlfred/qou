---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-035-91-complexes-of-varieties-and-their-compactifica
section_title: "Complexes of varieties and their compactifications"
section_number: 9.1
pages: 52-54
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
by SmAﬀ/A1 the category of smooth aﬃne varieties X together with a
structure map f : X→ A1. Note that we do not require f to be smooth.
We often write X instead of (X,f ). Let Z[SmAﬀ/A1] be the additive hull
of SmAﬀ/A1:
• the objects are the objects of SmAﬀ /A1;
• the morphisms are formal Z-linear combinations of morphisms in
SmAﬀ/A1, more precisely for connected X we have
HomZ[SmAﬀ/A1]((X,Y ) = Z[MorSmAﬀ/A1(X,Y )];
• the disjoint union is the direct sum.
We denote by C+(SmAﬀ/A1) the category of bounded below homological
complexes over Z[SmAﬀ/A1].
EXPONENTIAL PERIODS AND O-MINIMALITY 53
We denote by Sm/P1 and SmProj/P1 the category of smooth and smooth
projective varieties X, respectively, together with a structure map f : X→
P1. As in the aﬃne case we deﬁne Z[Sm/P1], Z[SmProj/P1], as well as
C+(Z[Sm/P1]) and C+(Z[SmProj/P1]).
Let X be a smooth variety, f : X→ A1. Recall from Section 1.3 that a
good compactiﬁcation of X relative to f is a pair ( ¯X, ¯f) where ¯X is smooth
and projective, ¯f : ¯X→ P1 a morphism and X→ ¯X is a dense open immer-
sion such that the complementX∞ is a divisor with simple normal crossings
and ¯f extends f.
Deﬁnition 9.1. Let (X•,f •)∈C+(SmAﬀ/A1). A good compactiﬁcation of
X• relative to f• is an object ( ¯X•, ¯f•)∈ C+(SmProj/P1) together with a
morphism ι• : X•→ ¯X• in C+(Sm/P1) such that for all n the morphism
ιn :Xn→ ¯Xn is a good compactiﬁcation relative to fn.
In particular, each ιn is assumed to be a morphism of varieties, not a
general morphism in Z[Sm/P1].
Lemma 9.2. LetX be a smooth variety and f : X→ A1 a morphism.
(1) The system of good compactiﬁcations of (X,f ) is ﬁltered.
(2) Given a morphism g : Y → X of smooth varieties and a good com-
pactiﬁcation of X relative to f there is a good compactiﬁcation ¯Y of
Y relative to f◦g and a morphism ¯Y→ ¯X over g.
Proof. Let X→ X1 and X→ X2 be good compactiﬁcations of X relative
to f. Let X ′
3 be the closure of X in X1×P1 X2. Let X3→ X ′
3 be a desin-
gularisation such that the complement X3 /integerdivideX is a simple normal crossings
divisor. A morphism h : X1→ X2 of good compactiﬁcations of X relative
to f is uniquely determined if it exists because X is dense in X1.
Let g : Y → X be a morphism of smooth varieties. Let ¯X be a good
compactiﬁcation of X relative to f. Choose any compactiﬁcation Y ′ of Y .
Possibly after replacing Y ′ by a blow-up, the map g extends to Y ′. Picking
a desingularisation ¯Y of Y ′ ﬁnishes the proof of this lemma. □
Corollary 9.3. Let (X•,f •) be a bounded below (homological) complex in
Z[SmAﬀ/A1]. Then the system of good compactiﬁcations of (X•,f •) is non-
empty, ﬁltering and functorial.
Proof. We construct ¯Xn by induction on n. For small enough n there is
nothing to show. Suppose we have constructed good compactiﬁ cations for
n<N . Let XN = ⋃ Xj
N be the decomposition into connected components.
The diﬀerentiald: XN→XN −1 is of the form d = ∑ m
i=1aigi for morphisms
gi : Xj(i)
N →XN −1 andai∈ Z. Let Yi be a good compactiﬁcation ofXN such
thatgi lifts. Let ¯XN be a common reﬁnement ofY1,...,Y m. By construction
d lifts to ¯XN. We need to check that the composition ¯XN→ ¯XN −1→ ¯XN −2
vanishes. This is a combinatorial identity on the coeﬃcient s of the gi. It
can be checked on the dense open subsets XN→XN −1→XN −2, where it
holds because X• is a complex. This ﬁnishes the proof of existence.
The same method also produces common reﬁnements of two good c om-
pactiﬁcations and lifts of morphisms of complexes. □
54 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER

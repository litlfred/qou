---
doc_id: arxiv-math-0407113v3
doc_title: "arXiv:math/0407113v3 [math.AG] 9 Jan 2013"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-2
source_pdf: 0407113v3.pdf
source_sha256: 2562f97dd14671cd
toc_source: inferred
doc_brief: "arXiv:math/0407113v3 [math.AG] 9 Jan 2013 — This paper is intended to provide a general reference for jet spaces and jet diﬀerentials, valid in maximal generality (at the level of EGA)."
---
arXiv:math/0407113v3  [math.AG]  9 Jan 2013
JETS VIA HASSE-SCHMIDT DERIVATIONS
Paul Vojta
University of California, Berkeley
8 January 2013
Abstract. This paper is intended to provide a general reference for jet spaces and jet
diﬀerentials, valid in maximal generality (at the level of EGA). The approach is rather
concrete, using Hasse-Schmidt (divided) higher diﬀerentials. Discussion of projectivized
jet spaces (as in Green and Griﬃths [G-G]) is included.
This paper contains a few brief notes on how to deﬁne jets using Hasse-Schmidt
higher derivations.
I wrote them in order to better understand jets, and also to generalize the situation
more fully to the situation of arbitrary schemes. This includes allowing singularities,
working in arbitrary characteristic (including mixed characteristic), and working in the
relative situation of one scheme over another.
Throughout this note, all rings (and algebras) are assumed to be commutative.
Most of this note consists of straightforward generalizations of the theory of deriva-
tions of order 1 , as found in Grothendieck [EGA] or Matsumura [M]. Most of this is
known already to the experts, but I am not aware of any general references, other than
([B-L-R], Sect. 9.6, proof of Lemma 2), [L], and ([Bu], Ch. 3, (3.14)). See also Green
and Griﬃths [G-G], in the context of complex manifolds.
Section 1 gives the basic deﬁnition of higher-order divided derivations and diﬀer-
entials, leading up to the basic property of jets that they correspond to arcs in the
scheme.
The fundamental object is the algebra HSm
B/A of divided diﬀerentials, re-
placing L
d≥0 SdΩB/A ; here m ∈N ∪{∞} . The algebra HSm
B/A is a graded algebra
in which the higher diﬀerentials have varying degrees; therefore there is no obvious
candidate for a module to replace ΩB/A .
Section 2 extends the usual ﬁrst and second fundamental exact sequences to the
context of higher diﬀerentials (with some changes in the leftmost term in each case).
Section 3 shows that higher diﬀerentials are preserved under passing to ´etale covers;
this then implies that the deﬁnitions are preserved under localization (which can also
Supported by NSF grant DMS-0200892.
1
2
PAUL VOJTA
be shown directly). In Section 4 this fact is used to patch together the algebras HSm
B/A
to get a graded sheaf of OX-algebras HSm
X/Y for an arbitrary morphism X →Y of
schemes. The relative jet space Jm(X/Y ) can then be deﬁned as SpecHSm
X/Y . In
particular, Jm(X/Y ) represents the functor Z 7→HomY (Z[[t]]/(tm+1), X) from Y -
schemes Z to the category of sets (see Theorem 4.5 for notation). If Y = Z = Spec k
for a ﬁeld k , then this means that k-rational points on the jet space correspond to
truncated arcs Spec k[t]/(tm+1) →X over k .
Basic properties of this jet space are described in Section 5. Section 6 shows that
projectivized jet spaces (as in Green and Griﬃths [G-G]) can be deﬁned as Proj HSm
X/Y
for m > 0 . Finally, Section 7 discusses how one might deﬁne log jet spaces, but any
actual work in this direction is postponed to a subsequent paper.
The Green-Griﬃths projective jet spaces correspond to a quotient of the subset of
“nonzero” jets by the action of Gm corresponding to linear contractions and expansions
of the corresponding arcs. Using the full automorphism group of k[t]/(tm+1) or k[[t]]
gives a smaller quotient with a natural completion ﬁrst deﬁned by J. G. Semple [S]
and further reﬁned by J.-P. Demailly [De] and others. These jet spaces may be more
suitable for arithmetic applications, since they throw out certain information which
may be extraneous. These quotients will be explored in a subsequent paper.
It should be noted that, in some ﬁelds, the term “jet space” has a diﬀerent meaning,
namely the space parametrizing elements of the completed local ring
b
OX,x , where X
is a smooth scheme over a ﬁeld k and x is a point of X . This type of jet space can
be readily deﬁned via Grothendieck’s theory of principal parts ([EGA 0], 20.4.14). See
also [Y].
A more general type of (arc) jet space is described in a paper of A. Weil [W],
in which he replaces k[t]/(tm+1) with an Artinian local ring, in the context of real
manifolds. I thank S. Kobayashi for mentioning this to me.
I thank Karen Smith for suggesting the use of Hasse-Schmidt derivations; I also
thank Mark Spivakovsky, Srinivas, Dan Abramovich, Mainak Poddar, Yogesh More,
Johannes Nicaise, and Martin Brandenburg for useful comments.

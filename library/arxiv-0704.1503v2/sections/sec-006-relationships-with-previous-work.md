---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of U_q(sl_n)"
section_id: sec-006-relationships-with-previous-work
section_title: "Relationships with previous work"
section_number: 6
source_pdf: https://arxiv.org/pdf/0704.1503v2
source_sha256: 47347b0245fb35c7
text_source: pdftotext (embedded text; mathematics is flattened, check the PDF for formulas)
licence: CC BY 4.0
doc_brief: "A Diagrammatic Category for the Representation Theory of U_q(sl_n) — 9 sections: Front matter; Introduction; The diagrammatic category Sym_n"
---
Chapter 6

Relationships with previous work
6.1 The Temperley-Lieb category
The usual Temperley-Lieb category (equivalently, the Kauffman bracket skein module) has
unoriented strands, and a ‘loop value’ of − [2]q . The category for Uq (sl2 ) described here has
oriented strands, and a ‘loop value’ of [2]q , along with orientation reversing ‘tags’, which
themselves can be ﬂipped for a sign. Nevertheless, the categories are equivalent, as described below (in parallel with a description of the relationship between my category for
Uq (sl4 ) and Kim’s previous conjectured one) in §6.4. The modiﬁcation of Khovanov homology described by myself and Kevin Walker in [26], producing a fully functorial invariant, is
based on a categoriﬁcation of the quantum group skein module, rather than the Kauffman
skein module.

6.2 Kuperberg’s spider for Uq (sl3 )
Kuperberg’s work on Uq (sl3 ) is stated in the language of spiders. These are simply (strict)
pivotal categories, with an alternative set of operations emphasised; instead of composition and tensor product, ‘stitch’ and ‘join’. Further, in a spider the isomorphisms such as
Hom(a, b ⊗ c) ∼
= Hom(a ⊗ c∗ , b) are replaced with identiﬁcations.In this and the following
sections, I’ll somewhat freely mix vocabularies.
In his work, the only edges that appear are edges labelled by 1, and there are
no tags. As previously pointed out, the only trivalent vertices in my construction at n =
3 involve three edges labelled by 1 (here I’m not counting the ﬂow vertices; remember
they’re secretly deﬁned in terms of the original vertices and tags). This means that in any
diagram, edges labelled by 2 only appear either at the boundary, connected to a tag, or in
the middle of an internal edge, with tags on either sides. Since tags cancel without signs
in the n = 3 theory, we can ignore all the internal tags.
There’s thus an easy equivalence between Kuperberg’s n = 3 pivotal category
(deﬁned implicitly by his spider) and mine. (In fact, this equivalence holds before or after
quotienting out by the appropriate relations.) In one direction, to his category, we send
(1, ±) → (1, ±) and (2, ±) → (1, ∓) at the level of objects, and ‘chop off’ any external 2-

67
edges, and their associated tag, at the level of morphisms.1 The functor the other direction
is just the ‘inclusion’. Of the two composition functors, the one on his category is actually
the identity; the one on mine is naturally isomorphic to the identity, via the tensor natural
transformation deﬁned by
φ(1,+) =

φ(1,−) =

φ(2,+) =

φ(2,−) =

6.3 Kim’s proposed spider for Uq (sl4 )
In the ﬁnal chapter of his Ph.D. thesis, Kim [21] conjectured relations for the Uq (sl4 ) spider.
These relations agree exactly with mine at n = 4. He discovered his relations by calculating
the dimensions of some small Uq (sl4 ) invariant spaces. As soon as it’s possible to write
down more diagrams with a given boundary than the dimension of the corresponding
space in the representation theory, there must be linear combinations of these diagrams
in the kernel. Consistency conditions coming from composing with ﬁxed diagrams which
reduce the size of the boundary enabled him to pin down all the coefﬁcients, although, as
with my work, he’s unable to show that he’s found generators for the kernel.

6.4 Tags and orientations
In this section I’ll describe an equivalence between my categories and the categories previously described for n = 2, in §6.1 and for n = 4, in §6.3. The description will also
encompass the equivalence described for n = 3 in §6.2; I’m doing these separately because
further complications arise when n is even.
The usual spider for Uq (sl2 ), the Temperley-Lieb category, has unoriented edges.
Similarly, Kim’s proposed spider for Uq (sl4 ) does not specify orientations on the ‘thick’
edges, that is, those edges labelled by 2. Moreover, as in Kuperberg’s Uq (sl3 ) spider, only
a subset of the edge labels I use appear; he only has edges labelled 1 and 2.
Nevertheless, those spiders are equivalent to the spiders described here. First, the
issue of the edge label 3 being disallowed is treated exactly as above in §6.2; we notice that
at n = 4, there are no vertices involving edges labelled 3, so we can remove any internal
3-edges by cancelling tags, and, at the cost of keeping track of a natural isomorphism,
remove external 3-edges too. There’s a second issue, however, caused by the unoriented
edges. The category equivalences we deﬁne will have to add and remove orientation data,
and tags.
1

This picturesque description needs a patch for the identity 2-edge; there we create a pair of tags ﬁrst, so
we have something to chop off at either end.

68
Thus we deﬁne two functors, ι, which decorates spider diagrams with ‘complete
orientation data’, and π, which forgets orientations and tags (entirely for n = 2, and only
on the 2 edges for n = 4). The forgetful functor also ‘chops off’ any 3 edges (in the n = 4
case), just like the functor in §6.2. The decorating functor ι simply ﬁxes an up-to-isotopy
representative of a diagram, and orients each unoriented edge up the page, placing tags at
critical points of unoriented edges as follows:
!
=

ι

ι

!

=

.

It’s well deﬁned because opposite tags cancel. The composition π ◦ ι is clearly the identity.
The other composition ι ◦ π isn’t quite, but is natural isomorphic to the identity, via the tag
maps.

6.5 Murakami, Ohtsuki and Yamada’s trivalent graph invariant
In [27], Murakami, Ohtsuki and Yamada (MOY, hereafter) deﬁne an invariant of closed
knotted trivalent graphs, which includes as a special case the HOMFLYPT polynomial.2
Their graphs carry oriented edge labels, and the trivalent vertices are exactly as my ‘ﬂow
vertices’. (They don’t have ‘tags’.) They don’t make any explicit connection with Uq (sln )
representation theory, although this is certainly their motivation. In fact, they say:
We also note that our graph invariant may be obtained (not checked yet) by
direct computations of the universal R-matrix. But the advantage of our deﬁnition is that it does not require any knowledge of quantum groups nor representation theory.
One of their closed graphs can be interpreted in my diagrammatic category Symn ;
pushing it over into the representation theory Rep Uq (sln ), it must then evaluate to a number. Presumably, this number must be a multiple of their evaluation (modulo replacing
their q with my q 2 ), with the coefﬁcient depending on the vertices appearing in the diagram, but not their connectivity. Thus given a suitable closed trivalent graph D, the two
evaluations would be related via
hDiMOY = λ(D) Repn (D) .

(6.5.1)

Knowing this evaluation coefﬁcient λ(D) explicitly would be nice. You might approach it
by either ‘localising’ the MOY formulation3 , or deriving a recursive version of the MOY
2
There’s also a ‘cheat sheet’, containing a terse summary of their construction, at http://katlas.math.
toronto.edu/drorbn/index.php?title=Image:The_MOY_Invariant_-_Feb_2006.jpg.
3
If you’re interested in trying, perhaps ask Dror Bar-Natan or myself, although we don’t have that much to
say; the localising step is easy enough.

69
evaluation function, writing the evaluation of a graph for n in terms of the evaluation
of slightly modiﬁed graphs for n − 1. In particular, there’s an evaluation function in my
category, obtained by branching all the way down to n = 0, which is of almost the same
form as their evaluation function. It’s a sum over multiple reduction paths, such that each
edge is traversed by as many reductions paths as its label. Moreover, each reduction path
comes with an index, indicating which step of the branching process it is ‘applied’ to the
diagram at. This index corresponds exactly to the labels in N in MOY, after a linear change
of variable. Writing down the details of this should produce a formula for λ(D).
Modulo the translation described in the previous paragraph, their (unproved)
Proposition A.10 is presumably equivalent to the n + Σa − Σb ≥ 0 case of Theorem 5.2.1.

6.6 Jeong and Kim on Uq (sln )
In [11], Jeong and Kim independently discovered a result analogous to both cases of Theorem 5.2.1, using a dimension counting argument to show that there must be such relations,
and ﬁnding coefﬁcients by gluing on other small webs. (Of course, they published ﬁrst,
and have priority on that theorem.) They never describe an explicit map from trivalent
webs to the representation theory of Uq (sln ), however; they posit relations for loops and
bigons, and I = H relations, which differ from ours up to signs, and use these to show
that the relations of Theorem 5.2.1 must hold in order to get the dimensions of spaces of
diagrams right.
They later make a conjecture which says (in my language) that even for 2k-gons
with k ≥ 3, each P-2k-gon can be written in terms of Q-2k-gons and smaller polygons. My
results show this conjecture is false.

6.7 Other work
Sikora, in [34], deﬁnes an invariant of oriented n-valent braided ribbon graphs. His graphs
do not have labels on the edges, and allow braidings of edges. The invariant is deﬁned by
some local relations, including some normalisations, a ‘traditional skein relation’ for the
braiding,

and a relation expressing a pair of n-valent vertices as a linear combination of braids

.

Easily, every closed graph evaluates to a number: the second relation above lets you remove all vertices, resulting in a linear combination of links, which can be evaluated via the
ﬁrst relation. He further explains the connection with Murakami, Ohtsuki and Yamada’s
work, giving a formula for their evaluation in terms of his invariant.

70
Although his work does not expressly use the language of a category of diagrams,
it’s straightforward to make the translation. He implicitly deﬁnes a braided tensor category, with objects generated by a single object, the unlabeled strand, and morphisms generated by caps, cups, crossings, and the n-valent vertices.
This category, with no more relations than he explicitly gives, ought to be equivalent to the full subcategory of Rep Uq (sln ) generated by tensor powers of the standard
representation. Note that this isn’t the same as the category FundRepUq (sln ) used here;
it has even fewer objects, although again its Karoubi envelope is the entire representation
category. However, I don’t think that this equivalence is obvious, at least with the currently available results. Certainly he proves that there is a functor to this representation
category (by explicitly construct Uq (sln ) equivariant tensors for the braiding, coming from
the R-matrix, and for the n-valent vertices). Even though he additionally proves that there
are no nontrivial quotients of his invariant, this does not prove that the functor to the representation theory is faithful. Essentially, there’s no reason why ‘open’ diagrams, such as
appear in the Hom spaces of the category, shouldn’t have further relations amongst them.
Any way of closing up such a relation would have to result in a linear combination of
closed diagrams which evaluated to zero simply using the initially speciﬁed relations. Alternatively, we could think of this as a question about‘nondegeneracy’: there’s a pairing
on diagrams, giving by gluing together pairs of diagrams with the same, but oppositely
oriented, boundaries. It’s C(q)-valued, since every closed diagram can be evaluated, but it
may be degenerate. That is, there might be elements of the kernel of this pairing which do
not follow from any of the local relations. See [25, §3.3] for a discussion of a similar issue
in sl3 Khovanov homology.
Perhaps modulo some normalisation issues, one can write down functors between his category and mine, at least before imposing relations. In one direction, send
an edge labeled k in my category to k parallel ribbons in Sikora’s category, and send each
vertex, with edges labeled a, b and c to either the incoming or outgoing n-valent vertex in
Sikora’s category. In the other direction, send a ribbon to an edge labeled 1, an n-valent
vertex to a tree of trivalent vertices, with n leaves labeled 1 (up to a sign it doesn’t matter, by the I = H relations, which tree we use), and a crossing to the appropriate linear
combination of the two irreducible diagrams with boundary ((1, +), (1, +), (1, −), (1, −)).
This suggests an obvious question: are the elements of the kernel of the representation functor I’ve described generated by Sikora’s relations? They need not be, if the
diagrammatic pairing on Sikora’s category is degenerate.
Yokota’s work in [40] is along similar lines as Sikora’s, but directed towards giving an explicit construction of quantum SU (n) invariants of 3-manifolds.

71

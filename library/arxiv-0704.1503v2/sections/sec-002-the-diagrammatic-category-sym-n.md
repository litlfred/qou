---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of U_q(sl_n)"
section_id: sec-002-the-diagrammatic-category-sym-n
section_title: "The diagrammatic category Sym_n"
section_number: 2
source_pdf: https://arxiv.org/pdf/0704.1503v2
source_sha256: 47347b0245fb35c7
text_source: pdftotext (embedded text; mathematics is flattened, check the PDF for formulas)
licence: CC BY 4.0
doc_brief: "A Diagrammatic Category for the Representation Theory of U_q(sl_n) — 9 sections: Front matter; Introduction; The diagrammatic category Sym_n"
---
Chapter 2

The ‘diagrammatic’ category Symn
Just as permutations form groups, planar diagrams up to planar isotopy form
pivotal categories. In what follows, we’ll deﬁne a certain ‘free (strict) pivotal category’,
Piv n along with a slight modiﬁcation called Symn obtained by adding some symmetries
and some relations for degenerate cases. Essentially, Piv n will be the category of trivalent
graphs, with edges carrying both orientations and labels 1 through n − 1, up to planar
isotopy.
For lack of a better place, I’ll introduce the notion of a matrix category here; given
any category C in which the Hom spaces are guaranteed to be abelian groups, we can
form a new category Mat (C), whose objects are formal ﬁnite direct sums of objects in C,
and whose morphisms are matrices of appropriate morphisms in C. Composition of morphisms is just matrix multiplication (here’s where we need the abelian group structure on
Hom spaces). If the category already had direct sums, then there’s a natural isomorphism
C∼
= Mat (C).

2.1 Pivotal categories
I’ll use the formalism of pivotal categories in the following. This formalism is essentially
interchangeable with that of spiders, due to Kuperberg [24], or of planar algebras, due to
Jones [13].1
A pivotal category is a monoidal category2 C equipped with
1. a cofunctor ∗ : C op → C, called the dual,
2. a natural isomorphism τ : 1C → ∗∗,
3. a natural isomorphism γ : ⊗ ◦ (∗ × ∗) → ∗ ◦ ⊗op ,
1
These alternatives are perhaps more desirable, as the pivotal category view forces us to make a artiﬁcial
distinction between the domain and codomain of a morphism. I’ll have to keep reminding you this distinction
doesn’t matter, in what follows. On the other hand, the categorical setup allows us to more easily incorporate
the notion of direct sum.
2
For our purposes, we need only consider strict monoidal categories, where, amongst other things, the
tensor product is associative on the nose, not just up to an isomorphism. The deﬁnitions given here must be
modiﬁed for non-strict monoidal categories.

6
4. an isomorphism e → e∗ , where e is the neutral object for tensor product, and
5. for each object c ∈ C, a ‘pairing’ morphism pc : c∗ ⊗ c → e.
with the natural isomorphisms satisfying certain coherence conditions, and the pairing
morphisms certain axioms, all given in [2].3 The primary example of a pivotal category
is the category of representations of an involutory or ribbon Hopf algebra [2]. A pivotal
functor between two pivotal categories should intertwine the duality cofunctors, commute
with the isomorphisms e → e∗ , and take pairing morphisms to pairing morphisms. It
should also intertwine the natural isomorphisms τ ; that is, for a functor F : C → D, we
require τFD(a) = F(τaC ). There’s a similar condition for γ.
In the case that τ and γ are simply the identity on each object (and e = e∗ ), we
say the pivotal category is strict. Unfortunately, representations of a Hopf algebra do not
generally form a strict pivotal category; τ cannot be the identity. However, every pivotal
category is equivalent to a strict pivotal category [2]. We’ll take advantage of this later!
In a pivotal category with e = e∗ and γ the identity (but not necessarily also τ ),
the axioms satisﬁed by the natural isomorphism τ simplify to the requirements that it’s a
tensor natural transformation: τa⊗b = τa ⊗ τb , and that τa∗ : a∗∗∗ → a∗ and τa∗ : a∗ → a∗∗∗
are inverse morphisms.4 In this same situation, the axioms for the pairing morphisms
simplify to:
1. For each object a,
=

.

(2.1.1)

2. For each morphism f : a → b,

=

.

(2.1.2)

3. For all objects a and b,

=

3

.

(2.1.3)

Actually, [6] is an earlier reference for the strict case (see below), and they cite a preprint of [15] for the
full version; however, the published version of that paper ended up introducing a slightly different notion, of
‘autonomy’ for duals.
4
This condition might also be stated as τ commuting with the cofunctor ∗.

7
From these, we can derive
Lemma 2.1.1. The dual of a morphism can be written in terms of the original morphism, components of τ , and the pairing morphisms as

=

Proof.

=

using by the naturality of τ , which becomes

=

by Equation (2.1.2), and ﬁnally

=

by Equation (2.1.1).
Note that the category of matrices over a pivotal category is still pivotal, in an
essentially obvious way.

2.2 Quotients of a free tensor category
To begin with, let’s just deﬁne a free (strict) monoidal category on some generating morphisms, which we’ll call Tn . We’ll then add some relations implementing planar isotopy

8
to obtain Piv n , and some more relations to obtain Symn . The objects of Tn form a monoid
under tensor product, with neutral object 0 (sometimes also called n), generated by the set
{1, . . . , n − 1, 1∗ , . . . , (n − 1)∗ }. The ‘generating morphisms’ are diagrams
,

,

,

for each a = 1, . . . , n − 1 (but not for the ‘dual integers’ 1∗ , . . . , (n − 1)∗ ), along with
,

,

,

and

(2.2.1)

again for each a = 1, . . . , n − 1, and ﬁnally
and

(2.2.2)

for each a, b, c = 0, 1, . . . , n − 1 such that a + b + c = n. We’ll sometimes speak of the
‘type’ of a vertex; the ﬁrst, outgoing, vertex here is of +-type, the second, incoming, vertex
is of −-type. We say a vertex is ‘degenerate’ if one of its edges is labelled with 0. Notice
there are no nondegenerate trivalent vertices for n = 2, and exactly one of each type for
n = 3. To read off the source of such a morphism, you read across the lower boundary of
the diagram; each endpoint of an arc labelled a gives a tensor factor of the source object,
either a if the arc is oriented upwards, or a∗ if the arc is oriented downwards. To read the
target, simply read across the upper boundary. Thus the source of

is 0, and the target

is a ⊗ b ⊗ c. All morphisms are then generated from these, by formal tensor product and
composition, subject only to the usual identities of a tensor category.
Next Piv n . This category has exactly the same objects. The morphisms, however,
are arbitrary trivalent graphs drawn in a strip, which look locally like one of the pictures
above, up to planar isotopy ﬁxing the boundary of the strip. (Any boundary points of the
graph must lie on the boundary of the strip.) Thus the graphs are oriented, with each edge
carrying a label 1 through n, and edges only ever meet bivalently as in Equation (2.2.1)
or trivalently as in Equation (2.2.2). Being a little more careful, we should ask that the
diagrams have product structure near the boundary, that this is preserved throughout the
isotopies, and that small discs around the trivalent vertices are carried around rigidly by
the isotopies, so we can always see the ordering (not just the cyclic ordering) of the three
edges incident at a vertex. (Note, though, that we’re not excited about being able to see
this ordering; we’re going to quotient it out in a moment.) The source and target of such a
graph can be read off from the graph exactly as described for the generators of Tn above.
Next, we make this category into a strict pivotal category. For this, we need to
deﬁne a duality functor, specify the evaluation morphisms, and then check the axioms of
§2.1. The duality functor on objects is deﬁned by 0∗ = 0 and otherwise (k)∗ = k∗ , (k∗ )∗ = k.
On morphisms, it’s a π rotation of the strip the graph is drawn in. Clearly the double dual
functor ∗∗ is the identity on the nose. The evaluation morphisms for a = 1, . . . , n − 1 are

9
‘leftwards-oriented’ cap diagrams; the evaluation morphisms for a = 1∗ , . . . , n − 1∗ are
‘rightwards-oriented’. The axioms in Equation (2.1.1) and (2.1.2) are then satisﬁed automatically, because we allow isotopy of diagrams. The evaluation morphisms for iterated
tensor products are just the nested cap diagrams, with the unique orientations and labels
matching the required source object. This deﬁnition ensures the axiom of Equation (2.1.3)
is satisﬁed.
There’s a (tensor) functor from Tn to Piv n , which I’ll call Draw. Simply take a
morphism in Tn , which can be written as a composition of tensor products of generating
morphisms, and draw the corresponding diagram, using the usual rules of stacking boxes
to represent composition, and juxtaposing boxes side by side to represent tensor product.
The resulting diagram can then be interpreted as a morphism in Piv n . This is well-deﬁned
by the usual nonsense of [14], that the identities relating tensor product and composition
in a tensor category correspond to ‘rigid’ isotopies (that is, isotopies which do not rotate
boxes). The functor is obviously full; or at least, obviously modulo some Morse theory.
The kernel of this functor is generated by the extra isotopies we allow in Piv n . Thus, as a
tensor ideal of Tn , ker Draw is generated by

=

=

, (2.2.3)

=

=

,

=

=

,

(2.2.4)

(2.2.5)
and
=

=

.

(2.2.6)

There are other obvious variations of Equations (2.2.3) (rotating the vertex other way) and
(2.2.5) (tags pointing the other way), but these follow easily from the ones given here.
Whenever we want to deﬁne a functor on Piv n by deﬁning it on generators, we need to
check these morphisms are in the kernel.
Finally, we can deﬁne the category we’re really interested in, which I’ll call Symn .
We’ll add just a few more relations to Piv n ; these will be motivated shortly when we deﬁne
a functor from Tn to the representations category of Uq (sln ). This functor will descend to
the quotient Piv n , and then to the quotient Symn , and the relations we add from Piv n to
Symn will be precisely the parts of the kernel of this functor which only involve a single

10
generator. The real work of this thesis is, of course, understanding the rest of that kernel!
We add relations insisting that the trivalent vertices are rotationally symmetric
=

,

=

,

(2.2.7)

that opposite tags cancel
=

,

(2.2.8)

that dual of a tag is a ±1 multiple of a tag
= (−1)(n+1)a

= (−1)(n+1)a

,

,

(2.2.9)

and that trivalent vertices ‘degenerate’ to tags
=

=

.

(2.2.10)

Notice here we’re implicitly using the canonical identiﬁcations between the objects 0 ⊗ a,
a, and a ⊗ 0, available because our tensor categories are strict.
Clearly the element of ker Draw in Equation (2.2.3) can be constructed by tensor
product and composition out of the briefer rotations in Equation (2.2.7), and so in checking
the well-deﬁnedness of a functor on Symn , we only need to worry about the latter.

2.3 Flow vertices
We’ll now introduce two new types of vertices. You could add them as diagrammatic generators, then impose as relations the formulas below, but it’s less cumbersome to just think
of them as a convenient notation. In each of these vertices, there will be some ‘incoming’
and some ’outgoing’ edges, and the sum of the incoming edges will be the same as the
sum of the outgoing edges.
Deﬁnition 2.3.1. The ‘ﬂow vertices’ are
=
and
=

.

11
The convention here is that the ‘hidden tag’ lies on the ‘thick’ edge, and points
counterclockwise. These extra vertices will be convenient in what follows, hiding a profusion of tags. ‘Splitting’ vertices are of +-type, ‘merging’ vertices are of −-type.

2.4 Polygonal webs
To specify the kernel of the representation functor, in §5, we’ll need to introduce some
notations for ‘polygonal webs’. These webs will come in two families, the ‘P’ family and
the ‘Q’ family. In each family, the vertices around the polygon will alternate in type. A
boundary edge which is connected to a +-vertex in a P-polygon will be connected to a
−-vertex in a Q-polygon.
For a, b ∈ Zk deﬁne5 the boundary label pattern
L(a, b) = (bk − a1 , −) ⊗ (bk − ak , +) ⊗ · · · ⊗ (b2 − a2 , +) ⊗ (b1 − a2 , −) ⊗ (b1 − a1 , +).
n
for max b ≤ l ≤ min a + n
We’ll now deﬁne some elements of HomSymn (∅, L(a, b)), Pa,b;l
n
and Qa,b;l for max a ≤ l ≤ min b by

n
=
Pa,b;l

=

5

(2.4.1)

I realise this deﬁnition is ‘backwards’, or at least easier to read from right to left than from left to right.
Sorry—I only realised too late.

12
and

Qna,b;l =

=

.

(2.4.2)

(The diagrams are for k = 3, but you should understand the obvious generalisation for any
k ∈ N.) You should consider the ﬁrst of each pair of diagrams simply as notation for the
second. Each edge label is a signed sum of the ‘ﬂows labels’ on either side, determining
signs by relative orientations. It’s trivial6 to see that for web diagrams with only ‘2 in, 1
out’ and ‘1 in, 2 out’ vertices, it’s always possible to pick a set of ﬂow labels corresponding
to an allowable set of edge labels. Not every set of ﬂow labels, however, gives admissible
edge labels, because the edge labels must be between 0 and n. The allowable ﬂow labels
for the P- and Q-polygons are exactly those for which ai , ai+1 ≤ bi ≤ n + ai , n + ai+1 .
Further, there’s a Z redundancy in ﬂow labels; adding a constant to every ﬂow label in a
diagram doesn’t actually change anything. Taking this into account, there’s a ﬁnite set of
n
and
pairs a, b for each n and k. The inequalities on the ‘internal ﬂow label’ l for both Pa,b;l
n
Qa,b;l simply demand that all the internal edges have labels between 0 and n, inclusive.
We denote the subspace of HomSymn (∅, L(a, b)) spanned by all the P-type polygons by AP na,b , and the subspace spanned by the Q-type polygons by AQna,b . The space
AP na,b is min a − max b + n − 1 dimensional (or 0 dimensional when this quantity is negative), and the space AQna,b is max a − min b + 1 dimensional.
A word of warning; a and b each having k elements does not necessarily mean
n
that Pa,b;l
or Qna,b;l are honest 2k-gons. This can fail in two ways. First of all, if some
ai = bi , ai + n = bi , ai+1 = bi or ai+1 + n = bi , then one of the external edges carries a
trivial label. Further, when l takes on one of its extremal allowed values, at least one of
the internal edges of the polygon becomes trivial, and the web becomes a tree, or a disjoint
union of trees and arcs. For example (ignoring the distinction between source and target
of morphisms; strictly speaking these should all be drawn with all boundary points at the
6

Actually, perhaps only trivial after acknowledging that the disk in which the diagrams are drawn is simply
connected.

13
top of the diagram),
4
P(0,0,0),(1,1,1);1
=

4
P(0,0,0),(1,1,1);2
=

4
P(0,0,0),(1,1,1);3
=

4
P(0,0,0),(1,1,1);4
=

5
P(0,1,1),(2,2,2);2
=

5
P(0,1,1),(2,2,2);3
=

5
P(0,1,1),(2,2,2);4
=

5
P(0,1,1),(2,2,2);5
=

and

Finally, it’s actually possible for a P-type polygon and a Q-type polygon to be
equal in Symn . This can only happen in the case that a and b each have length 2, or at any
length, when either a or b is constant. This only involves polygons with extreme values of
the internal ﬂow label l. Speciﬁcally
Lemma 2.4.1. If a and b are each of length 2,
n
n
Pa,b;max
b = Qa,b;min b

and
n
n
Pa,b;min
a+n = Qa,b;max a .

→
Further, even if a and b have length greater than 2, when a is a constant vector a = −
a
→
−
and when b is a constant vector b = b

n
n
P−
→
→
a ,b;a+n = Q−
a ,b;a

n
Pn−
→ =Q −
→
a, b ;b

a, b ;b

in Sym. Otherwise, the P- and Q-polygons are linearly independent in Symn . In particular,
dim(AP na,b ∩ AQna,b ) is 0, 1 or 2 dimensional, depending on whether neither a nor b are constant,
one is, or either both are or a and b have length 2.
For example
= Q3(0,0),(1,1);1 ,

3
P(0,0),(1,1);1
=

3
P(0,0),(1,1);2
=

,

14
and
3
P(0,0),(1,1);3
=

= Q3(0,0),(1,1);0 .

2.4.1 Rotations
It’s important to point out that the two types of polygons described above are actually
closely related. In fact, by a ‘rotation’, and adding some tags, we can get from one to the
other. This will be important in our later descriptions of the kernel of the representation
functor. Unsurprisingly, this symmetry between the types of polygons is reﬂected in the
kernel, and we’ll save half the effort in each proof, essentially only having to deal with one
of the two types.
First, by rotl : Zk → Zk we just mean ‘rotate left’:
rotl(a1 , a2 , . . . , ak ) = (a2 , . . . , ak , a1 ),
and by rotr : Zk → Zk ‘rotate right’.
Lemma 2.4.2. Writing the identity out by explicit tensor products and compositions would be
tedious; much easier is to write it diagrammatically ﬁrst off:

=

,

(2.4.3)

although keep in mind that we intend the obvious generalisation to arbitrary size polygons, not just
squares.
Proof. It’s just a matter of using isotopy, the deﬁnition of the ‘ﬂow vertices’ in §2.3 and
cancelling tags by Equation (2.2.8).

=

=

=

=

.

15
Notice that it’s actually not important which way the tags point in Equation
(2.4.3); we could reverse them, since by Equation (2.2.9) we’d just pick up an overall sign
of (−1)(n+1)(2Σb−2Σa) = 1. We’ll sometimes write Equation (2.4.3) as

n
Pb−n,rotl(a);l
= drotl Qna,b;l
or equivalently, re-indexing



n
Pa,b;l
= drotl Qnrotr(b),a+n;l

where the operation drotl is implicitly deﬁned by Equation (2.4.3). (You should read drotl
as ‘diagrammatic rotation’, and perhaps have the ‘d’ preﬁx remind you that we’re not just
rotating, but also adding a tag, called d in the representation theory, to each external edge.)
The corresponding identity writing a Q-polygon in terms of a P-polygon is

n
Qnrotr(b),a+n;l = drotl Pa,b;l
or



n
Qna,b;l = drotl Pb−n,rotl(a);l
.

16

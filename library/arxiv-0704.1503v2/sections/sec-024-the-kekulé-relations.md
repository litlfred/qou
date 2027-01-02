---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-024-the-kekulé-relations
section_title: "The Kekulé relations"
section_number: null
pages: 49-51
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
The Kekul´e relations
Friedrich August Kekul´e is generally thought to have been the ﬁrst to suggest the cyclic
structure of the benzene molecule [38]. A simplistic description of the benzene molecule is
as the quantum superposition of two mesomers, each with alternating double bonds
.
The similarity to the relation between the two hexagonal diagrams in Sym4/ ker,
+
=
+
(5.3.1)
discovered by Kim [21], prompted Kuperberg to suggest the name ‘Kekul´e relation’, even
though in my classiﬁcation all of the relations for Uq(sl2) and Uq(sl3) are also of this type!
In the following, we’ll use the convenient notation Px = Σx −max x, Px =
Σx −min x. (With the convention that P∅= P∅= 0.)
Deﬁnition 5.3.1. We’ll say a set of ﬂow labels (a, b) is n-hexagonal if there’s a sequence of
six elements of L(a, b), each non-trivial for n, i.e. between 1 and n −1 inclusive, which are
alternately incoming and outgoing edges.
44
Remark. It’s not enough to simply say there are 6 non-trivial edges. For example, the
boundary labels
((5, +), (1, −), (0, +), (1, −), (0, +), (1, −), (0, +), (1, −), (0, +), (1, −), (0, +), (1, −))
seem to allow hexagonal webs, but modulo the I = H relations, the P-polygons are all
actually bigons in disguise.
Theorem 5.3.2. The subspaces APRn
a,b ⊂APn
a,b ⊂HomSymn(∅, L(a, b)) and AQRn
a,b ⊂
AQn
a,b ⊂HomSymn(∅, L(a, b)) deﬁned by
APRn
a,b = spanA



−Pa+1
X
k=−Pb
(−1)j+k
j + k −max b
j −Σb

q
min a + n −j −k
Σa + n −1 −j

q
Pn
a,b;j+k



Σa+n−1
j=Σb
(5.3.2)
AQRn
a,b = spanA





−Pb+ n|∂|
2 +1
X
k=−Pa
(−1)j+k
j + k −max a
j −Σa

q
×
×

min b −j −k
Σb −n(|∂|
2 −1) −1 −j

q
Qn
a,b;j+k







Σb−n( |∂|
2 −1)−1
j=Σa
(5.3.3)
are in the kernel of the representation functor. Moreover, when the representation functor is re-
stricted to APn
a,b, its kernel is exactly APRn
a,b, and similarly for AQn
a,b and AQRn
a,b. Further, in
the case that (a, b) is n-hexagonal, when the representation functor is restricted to APn
a,b + AQn
a,b,
its kernel is exactly APRn
a,b + AQRn
a,b.
The proof appears in §5.7.
Remark. It’s worth being a little careful here; remember from Lemma 2.4.1 that sometimes
APn
a,b∩AQn
a,b̸ = 0; when a or b is constant, the intersection is 1 dimensional, and when both
are constant, but not equal, it’s 2 dimensional. Besides this, however, you can understand
the second half of the above Theorem as saying that there are no relations between P-type
polygons, and Q-type polygons, when those polygons are at least hexagons. In particular,
this contradicts the conjecture of [11], which expected to ﬁnd relations looking like the
‘square-switch’ relations described in Theorem 5.2.1 amongst larger polygons.
The elements of APRn
a,b described above have ‘breadth’ Pb −Pa + 2; that is,
they have that many terms. We can generalise the deﬁnition of n-hexagonal to say that a
pair (a, b) has n-circumference at least 2k if there’s a sequence of 2k edges in L(a, b), which
are nontrivial for n and alternately incoming and outgoing. Then
Lemma 5.3.3. If (a, b) has n-circumference at least 2k, the breadth of the relations in APRn
a,b is
at least k + 1. In particular, the only place that relations of breadth 2 appear is when (a, b) has
n-circumference no more than 2.
The proof appears in §5.7, after Lemma 5.7.7.
45

---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of U_q(sl_n)"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
source_pdf: https://arxiv.org/pdf/0704.1503v2
source_sha256: 47347b0245fb35c7
text_source: pdftotext (embedded text; mathematics is flattened, check the PDF for formulas)
licence: CC BY 4.0
doc_brief: "A Diagrammatic Category for the Representation Theory of U_q(sl_n) — 9 sections: Front matter; Introduction; The diagrammatic category Sym_n"
---
A Diagrammatic Category for the Representation Theory of Uq (sln )
by

arXiv:0704.1503v2 [math.QA] 30 Nov 2026

Kim Morrison

B.Sc. (Hons) (University of New South Wales) 2001

A dissertation submitted in partial satisfaction of the
requirements for the degree of
Doctor of Philosophy
in
Mathematics
in the
GRADUATE DIVISION
of the
UNIVERSITY of CALIFORNIA, BERKELEY

Committee in charge:
Professor Vaughan Jones, Chair
Professor Richard Borcherds
Professor Steve Evans
Spring 2007

A Diagrammatic Category for the Representation Theory of Uq (sln )

Copyright 2007
by
Kim Morrison

1

Abstract

A Diagrammatic Category for the Representation Theory of Uq (sln )
by
Kim Morrison
Doctor of Philosophy in Mathematics
University of California, Berkeley
Professor Vaughan Jones, Chair
This thesis provides a partial answer to a question posed by Greg Kuperberg in [24] and
again by Justin Roberts as problem 12.18 in Problems on invariants of knots and 3-manifolds
[28], essentially:
Can one describe the category of representations of the quantum group Uq (sln )
(thought of as a spherical category) via generators and relations?
For each n ≥ 0, I deﬁne a certain tensor category of trivalent graphs, modulo isotopy, and construct a functor from this category onto (a full subcategory of) the category
of representations of the quantum group Uq (sln ). One would like to describe completely
the kernel of this functor, by providing generators for the tensor category ideal. The resulting quotient of the diagrammatic category would then be a category equivalent to the
representation category of Uq (sln ).
I make signiﬁcant progress towards this, describing certain elements of the kernel, and some obstructions to further elements. It remains a conjecture that these elements
really generate the kernel. The argument is essentially the following. Take some trivalent
graph in the diagrammatic category for some value of n, and consider the morphism of
Uq (sln ) representations it is sent too. Forgetting the full action of Uq (sln ), keeping only a
Uq (sln−1 ) action, the source and target representations branch into direct sums, and the
morphism becomes a matrix of maps of Uq (sln−1 ) representations. Arguing inductively
now, we attempt to write each such matrix entry as a linear combination of diagrams for
n − 1. This gives a functor dGT between diagrammatic categories, realising the forgetful
functor at the representation theory level. Now, if a certain linear combination of diagrams
for n is to be in the kernel of the representation functor, each matrix entry of dGT applied
to that linear combination must already be in the kernel of the representation functor one
level down. This allows us to perform inductive calculations, both establishing families of
elements of the kernel, and ﬁnding obstructions to other linear combinations being in the
kernel.
This thesis is available electronically from the arXiv, at arXiv:0704.1503, and at
http://tqft.net/thesis.

iii

Contents
1 Introduction
1.1 Summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
1.2 The Temperley-Lieb algebras . . . . . . . . . . . . . . . . . . . . . . . . . . .
1.3 Kuperberg’s spiders . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .

1
1
3
4

2 The ‘diagrammatic’ category Symn
2.1 Pivotal categories . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
2.2 Quotients of a free tensor category . . . . . . . . . . . . . . . . . . . . . . . .
2.3 Flow vertices . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
2.4 Polygonal webs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .

5
5
7
10
11

3 Just enough representation theory
3.1 The Lie algebra sln . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
3.2 The quantum groups Uq (sln ) . . . . . . . . . . . . . . . . . . . . . . . . . . .
3.3 Representations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
3.4 Strictifying Rep Uq (sln ) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
3.5 Generators for FundRepUq (sln ) . . . . . . . . . . . . . . . . . . . . . . . . .
3.6 The representation functor . . . . . . . . . . . . . . . . . . . . . . . . . . . . .

16
16
17
17
21
23
29

4 The diagrammatic Gel‘fand-Tsetlin functor
4.1 Deﬁnition on generators . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
4.2 Descent to the quotient . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
4.3 Calculations on small webs . . . . . . . . . . . . . . . . . . . . . . . . . . . .
4.4 A path model, and polygons. . . . . . . . . . . . . . . . . . . . . . . . . . . .

31
31
33
36
37

5 Describing the kernel
5.1 The I = H relations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
5.2 The square-switch relations . . . . . . . . . . . . . . . . . . . . . . . . . . . .
5.3 The Kekulé relations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
5.4 More about squares . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
5.5 A conjecture . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
5.6 Examples: Uq (sln ), for n = 2, 3, 4 and 5. . . . . . . . . . . . . . . . . . . . . .
5.7 Proofs of Theorems 5.1.1, 5.2.1 and 5.3.2 . . . . . . . . . . . . . . . . . . . . .

41
41
42
43
45
45
46
52

iv
6 Relationships with previous work
6.1 The Temperley-Lieb category . . . . . . . . . . . . . . . . . . . . . . . . . . .
6.2 Kuperberg’s spider for Uq (sl3 ) . . . . . . . . . . . . . . . . . . . . . . . . . . .
6.3 Kim’s proposed spider for Uq (sl4 ) . . . . . . . . . . . . . . . . . . . . . . . . .
6.4 Tags and orientations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
6.5 Murakami, Ohtsuki and Yamada’s trivalent graph invariant . . . . . . . . .
6.6 Jeong and Kim on Uq (sln ) . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
6.7 Other work . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .

66
66
66
67
67
68
69
69

7 Future directions

71

Bibliography

74

A Appendices
A.1 Boring q-binomial identities . . . . . . . . . . . . . . . . . . . . . . . . . . . .
A.2 The Uq (sln ) spider cheat sheet. . . . . . . . . . . . . . . . . . . . . . . . . . .

77
77
79

v

Acknowledgements
First I’d like to thank Vaughan for being such a great advisor. I’m glad he took a chance on
me, and I hope he’s not too disappointed by the complete absence of subfactors in what follows! I’m grateful for so many things; good advice, lots of mathematics, constant interest
and encouragement, gentle reminders to keep climbing and work in balance, windsurﬁng
lessons, and a great friendship.
Thanks also to Dror Bar-Natan and Kevin Walker. I’ve learnt a ton from each of
them, thoroughly enjoyed working with them, and look forward to more! And further
thanks to Greg Kuperberg, for introducing me to the subject this thesis treats, and taking
interest in my work. Conversations with Joel Kamnitzer, Mikhail Khovanov, Ari Nieh, Ben
Webster, Noah Snyder and Justin Roberts helped me along the way.
Thanks to my family, Pam, Graham and Adele Morrison, for endless love and
support. And ﬁnally, thanks to my friends Nina White, Yossi Farjoun, Rahel Wachs, Erica
Mikesh, and Carl Mautner.

1

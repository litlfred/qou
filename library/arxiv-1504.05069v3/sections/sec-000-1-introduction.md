---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-3
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
1.1. The framework 3
1.2. Outline of the paper 5
2. The diagrammatic categories 6
2.1. Deﬁnition of the category ∞-Webgr and its subquotients 6
2.2. The diagrammatic super relations 9
2.3. Green and red clasps 12
2.4. Braidings 14
2.5. A collection of diagrammatic idempotents 16
3. Proofs of the diagrammatic presentations 19
3.1. Super q-Howe duality 19
3.2. The sorted equivalences 23
3.3. Proofs of the equivalences 26
4. Applications 29
4.1. The colored HOMFLY–PT polynomial via ∞-Webgr 30
4.2. The colored slN-link polynomials via the categories N-Webgr 32
5. Generalization to webs for glN|M 32
References 36
1. Introduction
Let Uq(glN) be the quantum enveloping Cq = C(q)-algebra for glN with q being generic.
Let glN-Modes denote the braided monoidal category of Uq(glN)-modules1 tensor generated
by exterior
⋀k
q CN
q and symmetric Syml
qCN
q powers and Uq(glN)-intertwiners between them.
We denote by ˇH an idempotented version of the direct sum of all Iwahori–Hecke algebras
H∞(q)=⨁
K∈Z≥0HK(q) of type A. Roughly, ˇH is the category obtained from the one-object
1We only consider ﬁnite-dimensional, left modules (of type 1) throughout the paper.
1
arXiv:1504.05069v3  [math.QA]  21 Nov 2017
2 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
categoryH∞(q) by adding formal Gyoja-Aiston idempotents corresponding to column and row
Young diagrams as new objects 2. By quantum Schur–Weyl duality , the categories glN-Modes
are quotients of ˇH and the added idempotents can be thought of as lifts of the exterior
⋀k
q CN
q
and the symmetric Syml
qCN
q powers.
We construct diagrammatic presentations of ˇH and glN-Modes by using the green–red web
categories∞-Webgr andN-Webgr. Morphisms in these Cq-linear categories are combinations
of planar, upward-oriented, trivalent graphs with edges labeled by positive integers and colored
black, green or red 3 modulo local relations. Objects are boundaries of such green–red webs,
i.e. ﬁnite sequences of positive integers, each of which additionally carries the color black,
green or red, indicated either by an actual coloring or by a subscript.
An example of a green–red web is:
5 2 6 1 7
6 6 7 2
5
7 1 8
2 3
5
1 6
A green integer k in a boundary sequence is meant to correspond to the Uq(glN)-module⋀k
q CN
q , a red integer l to Syml
qCN
q , and sequences of integers correspond to tensor products
of such. Vertical edges are identities on these Uq(glN)-modules and trivalent vertices encode
more interesting Uq(glN)-intertwiners. The integer 1 should be CN
q ∼=
⋀1
qCN
q ∼= Sym1
qCN
q
independent of the color green or red, so we color it black.
Our main result is:
Theorem. (The diagrammatic presentation ) The additive closures of ∞-Webgr and of
N-Webgr are braided monoidally equivalent to ˇH and glN-Modes respectively.
We will see that∞-Webgr admits an involution interchanging the colors green and red. An
almost direct consequence of this is a symmetry between the HOMFLY–PT polynomialPa,q(·)
of a linkL colored with⃗λ = (λ1,...,λ d) and the HOMFLY–PT polynomial ofL colored with
⃗λ T = ((λ1)T,..., (λd)T):
Proposition. (The colored HOMFLY–PT symmetry) We have
(1-1) Pa,q(L(⃗λ)) = ( −1)cPa,q−1
(L(⃗λ T)).
Here c is the sum of the number of nodes in the Young diagrams λi for 1≤i≤d.
Our results might help to understand symmetries observed within the homologies that
categorify the colored HOMFLY–PT polynomials, see [10, Section 5].
Moreover, we show that a straightforward generalization of our approach also leads to dia-
grammatic presentations for categories glN|M-Modes of Uq(glN|M)-modules tensor generated
2Adding only column idempotents, one obtains the type A Schur algebroids introduced in [30].
3We use colored diagrams in this paper. The colors (black, green and red) are important and we recommend
to read the paper in color. If the reader has a black-and-white version, then green will appear lightly shaded
and black and red can be distinguished since black edges are always labeled 1.
SUPER q-HOWE DUALITY AND WEB CATEGORIES 3
by exterior and symmetric powers of the vector representation. The presentations are given by
quotientsN|M-Webgr of∞-Webgr, which are obtained by killing Gyoja–Aiston idempotents
corresponding to box-shaped Young diagrams.

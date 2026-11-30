---
doc_id: arxiv-1404.1354v2
doc_title: "Principal minors and rhombus tilings"
section_id: sec-007-5-hermitian-networks
section_title: "Hermitian networks"
section_number: 5
pages: 13-14
source_pdf: arxiv-1404.1354v2.pdf
source_sha256: 09a117f125bf8364
toc_source: outline
doc_brief: "Principal minors and rhombus tilings — The algebraic relations between the principal minors of a generic n× n matrix are somewhat mysterious, see e.g. [LS09]."
---
In this section we examine the image of various subsets of M∗
n(C) under the correspondence
mapping matrices to networks. In particular, we describe the images of the set of real
symmetric matrices, the set of Hermitian matrices and the set of positive deﬁnite Hermitian
matrices. These descriptions not only parametrize the respective sets but answer the question
as to which collections of minors are possible 1.
Deﬁnition 5.1.
1Of course one answer is any Hermitian collections of 1 × 1 minors and all the relations saying that the
larger minors are determinants of these. We mean, however, to characterize the possible vectors by identities
and inequalities involving small collections of minors.
13
(i) A 2n-gon network (T,F ) with entries in R or C is said to be Hermitian if it satisﬁes
the condition that F (v) is real for all vertices v and for each face f∈U(T ) we have
|F (f)|2 =F (a)F (c) +F (b)F (d) (6)
wherea,b,c,d lists the vertices of f in cyclic order.
(ii) A Hermitian network (T,F ) is said to be positive if for all vertices v, the sign of F (v)
is σ(v).
The following result will be proved in Section 5.2.
Theorem 5.2. The following are equivalent.
(i) The matrix A∈M∗
n(R) or M∗
n(C) is Hermitian;
(ii) The network (T,F A,T ) is Hermitian for some T ;
(iii) The network (T,F A,T ) is Hermitian for every T .

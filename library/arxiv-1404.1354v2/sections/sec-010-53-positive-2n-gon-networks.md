---
doc_id: arxiv-1404.1354v2
doc_title: "Principal minors and rhombus tilings"
section_id: sec-010-53-positive-2n-gon-networks
section_title: "Positive 2n-gon networks"
section_number: 5.3
pages: 17-18
source_pdf: arxiv-1404.1354v2.pdf
source_sha256: 09a117f125bf8364
toc_source: outline
doc_brief: "Principal minors and rhombus tilings — The algebraic relations between the principal minors of a generic n× n matrix are somewhat mysterious, see e.g. [LS09]."
---
Recall that a positive 2n-gon network is a Hermitian network with the additional constraint
that the sign of F (v) is σ(v).
17
Theorem 5.7. The network associated to a positive deﬁnite Hermitian matrix is positive.
Conversely, a positive network gives rise to a positive-deﬁnite Hermitian matrix.
Proof. Suppose a network is positive. Under the network-matrix correspondence, the values
along the right-hand boundary of the network are σ(v) times the leading (upper-left princi-
pal) minors of the matrix. Sylvester’s criterion [HJ85, Theorem 7.2.5] states that positivity
of the leading minors of a Hermitian matrix (the ﬁrst k rows and columns, 1 ≤ k≤ n) is
equivalent to positive deﬁniteness of the matrix. Thus a positive network gives rise to a
positive deﬁnite matrix.
Conversely, if a matrix is positive deﬁnite, all its principal minors are positive and there-
fore the network is positive.
How are positive networks parametrized? On the standard network, do this as follows.
We assign values on ei arbitrarily and positively. Then on ei +ei+1 we assign any negative
values larger than −F (ei)F (ei+1), so that F (ei)F (ei+1) +F (ei +ei+1) > 0. Then on ei +
ei+1 +ei+2 assign any negative value larger than
F (ei +ei+1)F (ei+1 +ei+2)/F (ei+1).
Then on ei +ei+1 +ei+2 +ei+3 assign any positive value smaller than
−F (ei +ei+1 +ei+2)F (ei+1 +ei+2 +ei+3)/F (ei+1 +ei+2),
and so on. In each case except for the initial ei we have a bounded positive length open
interval to choose from.
Once the vertex values have been chosen, the face values are determined up to a unit real
or complex number. For R there are 2 choices of sign for each face value. Thus the space
of positive networks with nonzero face values is homeomorphic to a union of 2 n(n−1)/2 open
balls each of dimension
(n+1
2
)
. For C the argument of each face value can be chosen freely
so the space of positive Hermitian networks is homeomorphic to the product of a
(n
2
)
-torus
with a
(n+1
2
)
-ball (equivalently, (C∗)(n
2)× Cn).

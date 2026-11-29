---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-031
section_title: "Page 31"
section_number: null
pages: 31-31
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
Given a knot K and a clasp c in one of the combinatorial spiders presented here, consider the clasped
cabling of K. I.e., replace the strand of K by several strands tied together with c, for example:
(9)
The value of a web such as the one in Figure (9) is also a regular isotopy invariant of K; it is the Reshetikhin-
Turaev ribbon graph invariant of K colored by an irreducible representation whose weight is the highest
weight of c [17]. By the isomorphism between combinatorial and algebraic spiders, clasps are a complete set
in the sense that these clasped invariants yield all of the information about K that can be obtained from
applying the unclasped link invariants to all cablings of of K and all other satellites of K. Moreover, the
value of a clasped cabling of K can be computed more easily than an unclasped cabling, because clasped
web spaces are much smaller vector spaces than their unclasped counterparts.
8.4. Combinatorial consequences. Although Theorems 6.1,6.9, and 6.10 are properly results in repre-
sentation theory, they are also interesting as results in enumerative combinatorics. John Stembridge and
Richard Stanley [20] noted that a B2 basis web w ∈B(11 . . . 1) is equivalent to a matching of 2n cyclically
ordered points with no 6-point star, meaning that among the 2n points, there are no six in cyclic order no
six points p1, p2, p3, q1, q2, q3 with each pi matched to qi. On other hand, the number of such matchings with
no 2k-point star is known to be dim Inv(V ⊗2n), where V is the deﬁning representation of sp(2k −2) [21].
Thus, this special case of Theorem 6.9 was known previously.
It is interesting that ordinary trivalent graphs are related to the exceptional Lie algebra G2. One corollary
of this surprising connection is the following enumerative result:
Theorem 8.1. For n ≥3, let an be the number of triangulations of a ﬁxed convex n-gon such that at least
six triangles meet at each internal vertex, and let
A(x) = 1 + x2 +
X
n
anxn
be a generating function. For n ≥0, let
bn = dim InvG2(V (λ1)⊗n)
for n ≥0, and let
B(x) =
X
n
bnxn
be a generating function. Then
B(x) = A(xB(x)).
Proof: (Sketch) By Theorem 6.10, bn may equally well be deﬁned as the number of G2 basis webs with
n endpoints.
Each triangulation is dual to a connected basis web.
Equation (8.1) becomes a standard
relation between the number of connected graphs of a certain type and the number of disjoint unions of such
graphs. More precisely, consider n boundary points on a disk with one marked, and consider a basis web
w ∈B(11 . . . 1) with this boundary. Then w is given by an ordered tree whose vertices are its connected
components: The root is the component with the marked vertex, and the children of each component are

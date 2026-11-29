---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-003
section_title: "Page 3"
section_number: null
pages: 3-3
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
Theorem 2.1. There exist isomorphisms φn : Wn →Inv(V ⊗n).
Theorem 2.1 has few consequences in isolation; it only says that web spaces have the same dimension
as invariant spaces. By the Weyl character formula, dim Inv(V ⊗n) is the number of non-negative lattice
paths of length n in one dimension, and there is a standard combinatorial bijection between such paths and
crossingless matchings. (Idea: Both combinatorial sets are equivalent to balanced lists of parentheses of
length n, such as “(())()” when n = 6.)
A rotation operation is the linear extension to a web space of rotation of basis webs:
A join operation is a bilinear operation on a pair of web spaces. Given two basis webs, their join is given by
connecting their disks by a band:
A join operation extends bilinearly to arbitrary webs. Finally, a stitch operation is a linear transformation
between web spaces. Given a basis web, its stitch at an adjacent pair of vertices is given by connecting the
vertices by an arc:
If the result produces a closed loop, then strictly speaking, it is not a matching of vertices on the boundary
and therefore it is not a basis web. In this case, erase the closed loop and replace it by a factor of a, the
element of F chosen at the beginning:
a
The factor of a is a reminder that stitch is a linear operation whose value on a basis web might be a non-basis
web. A stitch also extends linearly from a family of map Bn →Wn−2 to a map Wn →Wn−2.
The combinatorial A1 spider, parameterized by a, is the list of web spaces, together with all rotation,
join, and stitch operations.
Theorem 2.2 (Rumer,Teller,Weyl). If a = −2, then the isomorphisms φn : Wn →Inv(V ⊗n) can be uniquely
chosen to send the operations of join to tensor product, stitch to contraction, and rotation to cyclic permu-
tation of tensor factors composed with negation.
(Diﬀerence in sign between rotation and cyclic permutation of tensor factors is explained in Section 3.)
The conversion of join to tensor product requires some explanation. Tensor products depend on a linear
ordering of tensor factors, but the vertices in a web are only cyclically ordered.
To realize an explicit
association between webs and invariant tensors, it is necessary to reﬁne the cyclic ordering to a linear
ordering. Then join or tensor product becomes a process of concatenation:
join

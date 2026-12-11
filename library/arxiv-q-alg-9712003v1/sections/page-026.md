---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-026
section_title: "Page 26"
section_number: null
pages: 26-26
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
(G2 case)
(7)
If attaching an H-web would result in an elliptic face, then there are two alternatives: Either an H-web
can be removed (possibly after introducing an internal type 2 strand by the above operations), or the two
endpoints make a “Y”:
or, in the G2 case, they make an “H” with only one type 2 strand:
In each of these exceptional cases, the operation indicated is the H-move.
The operation of cutting along a minimal path is slightly more complicated than before, because the
path might cut diagonally across a vertex in the B2 spider or contain a type 1 edge in the G2 spider. The
operation is deﬁned by ﬁrst introducing a type 2 edge, as is sometimes also necessary for an H-move, by
reversing the contraction operation of Figure (7). A core is deﬁned in the same way for all three rank 2
spiders. The stair-step construction is essentially the same as before. Each square is an H-web, with the
result that sewing together two cores with stair steps in between results in many internal type 2 strands,
which are removed by the operation of Figure (7).
The biggest diﬀerence between the three rank 2 cases is in the statement and proof of the analogues of
Lemma 6.8. We wish to check that, if s ∈{1, 2} and c and d are arbitrary clasps of weight λ and µ, then
|B([s]cd)| = dim Inv(Vs ⊗V (λ) ⊗V (µ)).
(8)
For this purpose, one would like to argue that an element of B([s]cd) has no hyperbolic faces. As before, it is
convenient to consider segregated clasps, where here a clasp is segregated if it is of the form 11 . . .122 . . .2,
as well as reverse segregated clasps of the form 22 . . .211 . . .1. In the B2 case, it is easy to enumerate the
elements of B([1]cd) if c is segregated and d is reverse segregated, as well as the elements of B([2]cd) if c
is reverse segregated and d is segregated. A web w in such a basis web set cannot have negative curvature,
and after removing bare strands, it is either empty or its the shape of its boundary is one of the following
(possibly with c and d switched):
d
c
c
d
d
c
In the G2 case, the computation is again simpler if one of c and d is segregated and the other is reverse
segregated. No webs in B([1]cd) have any negative curvature, but a web in B([2]cd) might have one negatively
curved face, namely one with three type 2 strands and one type 1 strand incident to it:
d
c
All other G2 webs in B([2]cd) are ﬂat. An exhaustive enumeration of such webs in both spiders veriﬁes
equation (8). The details are left to the reader.

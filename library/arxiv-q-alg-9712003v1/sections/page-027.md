---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-027
section_title: "Page 27"
section_number: null
pages: 27-27
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
Finally, in the G2 spider, unlike in the A2 and B2 spiders, web with a partly convex clasp does not
necessarily vanish in the clasped web space W([s1][s2] . . . [sn]). Recall that the clasped web space is deﬁned
as the subspace of the unclasped web space W(s1s2 . . . sn) spanned by non-elliptic webs with non-convex
clasps and no internal type 2 edges, and that there is also a kernel I([s1][s2] . . . [sn]) spanned by webs w such
that there is a cut path transverse to all edges of w which cuts oﬀa clasp of lower weight. In order to show
that the G2 spider is well-deﬁned, we need the following lemma:
Lemma 6.11. The spaces I([s1][s2] . . . [sn]) and W([s1][s2] . . . [sn]) are transverse in W(s1s2 . . . sn).
Proof:
Rank the webs in W(s1s2 . . . sn) ﬁrst by the number of vertices, and second by the sum of
the weights of minimal cut paths cutting oﬀeach string si. We consider a change of basis which is lower-
triangular with respect to this ranking: For each web w ∈W(s1s2 . . . sn), choose a minimal cut path pi
cutting oﬀeach si as close as possible to the boundary. The cut paths are unique by the G2 analogue of
Lemma 6.6, and they cannot cross, although they could in principle share segments. Recall the equation for
a double edge from the equations (4), rearranged slightly:
= −
+
−
1
q2 −1 + q−2
+
1
q + 1 + q−1
Applying this equation, we can convert every single edge contained in a path pi to a transverse double
edge; the other terms are all lower with respect to the ranking of webs. This produces a new basis for
W(s1s2 . . . sn) in which I([s1][s2] . . . [sn]) and W([s1][s2] . . . [sn]) are manifestly complements.
7. Explicit formulas for A2 clasps
Although internal clasps must exist by Section 5, the argument given there is too indirect for practical
computations. In this section, we give an explicit formulas for A2 clasps. Note ﬁrst that clasps are sent to
each other by composition with H webs:
+ −+ −
−+ −+
=
+ −
+ −
−+
−+
Thus, it suﬃces to derive a formula for segregated clasps.
Lemma 7.1. If s is a segregated sign string and t∗is another sign string of lower or incomparable weight,
then a basis web w ∈B(st) has either a “U” or a “Y” attached to s.
Proof:
The proof is also similar to that of Lemma 6.5. We assume the minimal counterexample. First,
the web w must be connected, for if a connected component meets t but not s, it may be discarded to
produce a smaller counterexample; if it meets s but not t, then it is a smaller counterexample; and if all
components meet both s and t, then one of them must be a smaller counterexample. Second, there can be
no “Y” or “H” attached at t, for otherwise they may be discarded to produce a smaller counterexample.
(Note that a “U” attached to t has already been eliminated.)
Since w is non-elliptic, the total exterior curvature is at least 360◦. Since there is no “U”, “Y”, or “H”
attached at t∗, the total curvature along t is at most 0◦. Moreover, unless w is a bare strand (which is not
a counterexample), the two arcs connecting s to t have curvature at most 120◦. By the hypothesis that s
has no “Y”, the curvature in each segregated segment of S is at most 0◦also. Finally, since s has no “U”,
the curvature at the single arc connecting opposite signs of s is at most 60◦, for a total of at most 300◦, a

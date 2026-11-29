---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-021
section_title: "Page 21"
section_number: null
pages: 21-21
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
on non-elliptic webs. If a web w connects p to q by a bare strand, h(w) is the same web with the orientation
of the strand reversed:
+
−
+
+
+
+
+
−
+
+
If there is an H-web attached at p and q, h(w) is w with the H-web removed:
−
+
+
+
+
+
−
+
+
+
If there is no H-web, then h(w) is w with an H-web attached:
+
+
−
+
+
+
+
+
−
+
It is easy to check that h(w) is non-elliptic if w is, and that h has an inverse. In fact, the inverse is also an
h-map.
In the notation of the above proof, we also say that w and h(w) diﬀer by an H-move.
Lemma 6.4. If α is a minimal cut path of w ∈B(ST ) separating S from T , it divides w into two parts
w1 ∈B(Sc) and w2 ∈B(c∗T ) with non-convex clasps c and c∗.
Proof:
If c were convex in w1, w1 would have a cut path α′ whose weight is lower than that of c, the
same as the weight of α. But α′ is also a cut path in w and has the same endpoints as α, contradicting the
hypothesis that α is minimal:
+
−
+
−
+
−
C
D
α′
α
Lemma 6.5. If α and β are cut paths from p to q of a basis web w and α is minimal, then the weight of α
is less than or equal to (and not incomparable to) the weight of β. If β is also minimal, the two parts of w
cut by β are the same as those of w cut by α up to H-moves.
Proof:
The proof is by induction on the complexity of w; assume that w is a minimal counterexample.
Assume also that, having chosen w, α and β are transverse and intersect minimally. First, we can discard
any structure of w not bounded by α∪β; the new web has no clasps and is non-elliptic since w is non-elliptic.
Second, we claim that α and β do not intersect except at their endpoints. For otherwise, let α′ be a segment
of α between two consecutive intersections x1 and x2, and let β′ be the arc of β from x1 to x2 (which are
not necessarily consecutive along β). Then the region between α′ and β′ is either empty, in which case α′
and β′ do not intersect minimally; or it constitutes a smaller counterexample than w for some choice of α′;

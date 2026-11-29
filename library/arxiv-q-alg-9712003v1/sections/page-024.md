---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-024
section_title: "Page 24"
section_number: null
pages: 24-24
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
Lemma 6.7. Let C be a sequence of clasps and let c be a clasp of weight λ. If w ∈B(C[c]), let f(w) be its
core. Then the map f : B(C[c]) →B(C; λ) is a bijection.
Using the above lemmas, we can prove Theorem 6.2:
Proof:
Let w1 ∈B(C; λ) and w2 ∈B(D; λ∗), and let c1 and c2 be the clasps of w1 and w2 of weight
λ and λ∗. Then we can either extend w1 to a basis web in B(Cc∗
2) or extend w2 to a basis web in B(Dc∗
1)
and then sew the two webs together; by the symmetry of the stair-step construction, the resulting web
w ∈B(CD) is the same in both cases. Deﬁne
f :
[
λ
(B(C; λ) × B(D; λ∗)) →B(CD)
by the above operation on pairs of cores. By Lemma 6.5 and the fact that H-moves preserve cores, there is
also a map
g : B(CD) →
[
λ
(B(C; λ) × B(D; λ∗))
given by splitting w along a minimal cut path and taking the cores of the two halves. By Lemma 6.7, f and
g are inverses. Using Lemma 6.7 again, we can see g as the bijection claimed by the theorem.
To prove Theorem 6.1, we need one additional lemma. Say that a sign string s is segregated if it is of the
form
+ + . . . + −−. . . −;
a sign string with only +’s or only −’s is automatically segregated. Likewise, say that a clasp is segregated
if it is of the form [s] for a segregated sign string s.
Lemma 6.8. Let c and d be segregated clasps of weight λ and µ. Then the web basis set B([+]cd) has has
one element if and only if λ∗= µ + λ1 µ∗= λ + λ1, or λ∗= µ + λ2 −λ1, and is empty otherwise.
Proof:
Consider ﬁrst three segregated clasps c, d, and e (one of which might be empty) of arbitrary
weight, and let w ∈B(cde). We claim that w must consist of a number of bare strands plus a ﬂat component,
as in the following example:
+
+
−
+
−−
++
+
The argument is similar to the proof of Lemma 6.5. Assume ﬁrst that w is not connected. If p and q are
adjacent endpoints of w, we deﬁne the curvature of the segment of the boundary of w from p to q as in
Lemma 6.5. Since w is non-elliptic, it must one the one hand have total exterior curvature at most 360◦.
On the other hand, there can be no “U” or “Y” attached along c, d, or e, and in there is only one place
along each clasp where an H is possible. The curvature at this H, if it is present, is at most 60◦, and the
curvature elsewhere along the clasps is at most 0◦. Moreover, unless w is a bare strand, the curvature at the
segments between the clasps is at most 60◦also. The largest possible total is 360◦exactly, so that w is ﬂat
and its boundary is qualitatively a hexagon:
c
d
e
If w is not connected, then the above argument applies to each connected component of w, with the additional
observation that at most one component of w can meet all three clasps c, d, and e. A component that only
meets two clasps is necessarily a bare strand.

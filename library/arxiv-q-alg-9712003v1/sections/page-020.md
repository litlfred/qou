---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-020
section_title: "Page 20"
section_number: null
pages: 20-20
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
Proof:
We assume the injectivity of Φ for unclasped web spaces, and we assume that w ∈B(st) is a
basis web. Let λ be the weight of s, and let w′ be w with an internal clasp attached The tensor Φ(w) may
be interpreted as a homomorphism, in particular as a composotion Vs →V (λ) →Vu →Vt, where u is the
transverse strand type of a minimal cut path that separates s from t in w. By hypothesis, the weight of u
is lower than that of s. Therefore any map V (λ) →Vu must vanish, so w′ must vanish.
The following result is then a corollary of the discussion of this section:
Theorem 5.3. The morphism Φ from the combinatorial to algebraic rank two spiders extends to clasped
spiders.
6. Equinumeration
6.1. The A2 case.
Theorem 6.1. Let C be an A2 clasp sequence and let wt C be the corresponding sequence of weights. Then
the vector spaces W(C) and Inv(V (wt C)) have the same dimension.
One of the main steps of the proof of Theorem 6.1 is the same as that of the proof of Theorem 2.3: Given
two clasp sequences C and D, there is a decomposition of vector spaces
Inv(V (wt C) ⊗V (wt D)) ∼=
M
µ
Inv(V (wt S) ⊗V (µ)) ⊗Inv(V (µ)∗⊗V (wt D)).
We wish to prove the corresponding decomposition of sets of basis webs:
Theorem 6.2. Given two clasp sequences C and D,
B(CD) ∼=
[
λ
(B(Ccλ) × B(c∗
λD)) ,
where for each weight λ, cλ is some clasp with weight λ.
Theorem 6.2 is more complicated than its analogue for the A1 spider, because there is no longer always
a unique minimal cut path separating the clasp sequences C and D:
+
+
−
−
Although the two cut paths in this example have the same weight, they have diﬀerent transverse strand
types and they yield webs in diﬀerent clasped web spaces. Yet not every ordering of the strands is always
possible. Nevertheless, there is a way to reconcile these diﬀerent decompositions and ameliorate the ordering
problem.
Indeed, order independence is a large part of the combinatorial content of Theorem 6.1. For example,
it implies the following result, which has an independent proof that is another warm-up to the proof of
Theorem 6.1.
Theorem 6.3. If two sign strings s1 and s2 of the unclasped A2 spider diﬀer only in order, then B(s1) and
B(s2) are equinumerous.
Proof:
The web
+
+
−
−
is the H-web. It suﬃces to consider the case in which s1 and s2 are the same except for one pair of transposed
signs at adjacent positions p and q. Then there is a bijection h : B(s1) →B(s2) that has the following eﬀect

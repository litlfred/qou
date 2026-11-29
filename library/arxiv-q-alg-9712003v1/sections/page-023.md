---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-023
section_title: "Page 23"
section_number: null
pages: 23-23
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
weight of the arc of β from p to q, for otherwise one path would provide a short-cut for the other and either
α or β would not be minimal. Thus the path γ that follows the perimeter of α ∪β must also be minimal:
c
β
α
γ
If we partially order cut paths by their distance from c, there is a unique maximal element.
Given w as in Lemma 6.6, deﬁne the core of w relative to c to be the web w′ ∈B(Cc′) obtained by cutting
away c along the cut path γ guaranteed by the lemma. Here c′ is another clasp with the same weight as
c. Let B(C; λ) be the set of all cores of webs w ∈B(Cc) for all clasps c of weight λ. Note that, since c is
non-convex in w, one of the minimal cut paths that separates c is parallel to c. Therefore, by Lemma 6.5, w
diﬀers from its core by H-moves. Note also that the core w′ has the property that no H-webs are attached
at c′, and that any web with this property is its own core.
We describe how an arbitrary basis web extends from one of its cores. Consider the following stair-step
construction of a basis web from a core. Suppose that w ∈B(C[s]) is a core relative to a clasp [s] of weight
λ = aλ1 + bλ2, and suppose that [s′] is an arbitrary clasp of the same weight. Then the strings s and s′ each
represent paths p and p′ from the the upper left corner to the lower right corner of an a × b rectangle, where
each “+” in s or s′ is a step to the right and each “−” is a step down:
s = + + −−−−++
s′ = −+ −+ −+ +−
+
+
−
−
−
+
+
−
+
−
+
−
+
+
−
−
p′
p
If an H-web is placed in each square as indicated, the two paths p and p′ delineate a sequence of connected
webs, separated by points or segments where p and p′ meet and may or may not cross. We attach each web
bounded below by p to w, and we invert and reverse the arrows of each web bounded above by p and then
attach it to w. The result is a web w′ ∈B(C[s′]) with core w:
If s1 and s2 are arbitrary strings of the same weight, we can set s′ to either in the stair-step construction,
which implies that any core w of a web in B(C[s1]) is also a core of a web in B(C[s2]). Moreover, it is easy
to check that, if w is ﬁxed, the collection of webs so produced is closed under H-moves. Since every basis
web is related to its core by H-moves, the stair-step construction produces all webs in B(Cc) for all c with
weight λ. In particular, we have demonstrated the following lemma:

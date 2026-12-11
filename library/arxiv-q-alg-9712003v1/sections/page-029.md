---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-029
section_title: "Page 29"
section_number: null
pages: 29-29
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
8.2. Generalized 6j symbols. Given four webs w1, w2, w3, and w4 and six clasps c12, c13, c14, c23, c24,
and c34 in some spider, their tetrahedron symbol is deﬁned as the value of the compound web
w1
w2
w3
w4
c12
c13
c14
c23
c34
c24
provided that the four webs wi are members of the appropriate clasped web spaces. The tetrahedron symbol
is closely related to the 6j symbol, which expresses the change of basis from
M
c14
W(c12c13c14) ⊗W(c43c42c41)
to
M
c23
W(c42c12c32) ⊗W(c13c43c23)
via the identiﬁcation of both with W(c12c13c43c42), where in general cij = c∗
ji. Up to normalization, the A1
tetrahedron symbol at q = 1 equals the Racah-Wigner 6j symbol used in mathematical physics [14]. Using
the A1 spider, Masbaum and Vogel have found a new proof of the Racah formula for the 6j symbol and its
quantum generalization [12]. The combinatorial rank 2 spiders could be equally useful for understanding the
rank 2 generalization of the 6j symbol.
8.3. Practical computation of rank 2 link invariants. If one is interested in computing link invariants,
equations (2), (3), and (4) can be interpreted as inductive rules for evaluating links and knotted graphs
without boundary in the web space W(∅). Mollard [13] and Sinha [19] have independently written computer
implementations of this algorithm for G2, and there are well-known computer programs to compute the
Jones, HOMFLY, and Kauﬀman polynomials using the same basic strategy.
Spiders suggest an alternative method for computing the same invariants which is more eﬃcient than
a direct application of the above rules to closed links and graphs. The method consists of assembling a
link projection, as a web, from indiviual crossings using spider operations, and reducing intermediate webs
to linear combinations of basis webs. For example, to evaluate the quantum A1 link invariant (the Jones
polynomial) of a ﬁgure eight knot, we can decompose the knot as a nested sequence of three tangles a, b,

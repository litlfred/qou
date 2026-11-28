---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-002
section_title: "Page 2"
section_number: null
pages: 2-2
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
2.: Cyclic permutation:
Inv(V ⊗W) →Inv(W ⊗V )
3.: Contraction:
Inv(V ⊗V ∗⊗W) →Inv(W)
Since V and W may themselves be tensor produts, cyclic permutation of two tensor factors yields cyclic per-
mutation of n tensor factors, but not general permutations. Also, contraction must be interpreted carefully,
because in a quantum group, one must reverse order when taking duals: (V ⊗W)∗∼= W ∗⊗V ∗.
A spider is an abstraction of a representation theory with these three operations. It is a collection of vector
spaces, or perhaps modules or sets, to be thought of as invariant spaces, together with abstract operations
called join, rotation, and stitch, to be thought of as tensor product, rotation, and contraction. It is both
convenient and conceptually important to depict these operations with certain planar graphs. These graphs
are called webs, hence the term “spider”.
Another motivation of the spider operations is that they really describe the entire equivariant tensor
category of representations of a group, Lie algebra, or quantum group. In general,
Hom(A, B) ∼= Inv(A∗⊗B),
the tensor product of two homomorphisms can be deﬁned in terms of tensor product and cyclic permutation
of invariants, and composition of homomorphisms can be deﬁned in terms of tensor product and contraction.
Contrariwise, the spider operations can be deﬁned in terms of tensor product and composition of morphisms.
For this reason, spiders are sometimes deﬁned as a type of (non-symmetric) tensor category. To construct
such a category, one must divide the tensor factors of an invariant space
Inv(V1 ⊗. . . ⊗Vn)
into smaller tensor products which serve as the domain and target of a space of morphisms. This involves
arbitrary choices that are extraneous to most of the arguments in this paper, so we will not usually treat
spiders as categories.
In this paper, we will deﬁne certain spiders in terms of generators and relations, and we will show that
they are isomorphic to the representation theories of rank two Lie algebras and the quantum deformations
of these representation theories. These results generalize a well-known construction for A1 = sl(2) that
ﬁrst arose in a paper of Rumer, Teller, and Weyl [18],that was developed later by Temperley and Lieb [22],
and that was greatly developed recently by Jones, Kauﬀman, Lickorish, Masbaum, and Vogel [5, 6, 10, 12].
Moreover, Frenkel and Khovanov have recently established that the bases of invariant spaces that arise when
one constructs the A1 spider by generators and relations are dual to the canonical bases of Lusztig [11]. We
conjecture that a similar phenomenon holds in the rank 2 cases.
1.1. Acknowledgements. The author would like to thank Sarah Witherspoon, Bruce Westbury, Igor
Frenkel, and Mikhail Khovanov for their attention to this paper and the work it presents. Also, the TEX
macro package PSTricks [23] was essential for typesetting the equations and ﬁgures.
2. The A1 spider and sl(2, F)
Let V ∼= F2 be the deﬁning representation of sl(2, F), where F is some ﬁeld of characteristic 0. (The
complex numbers C are a good choice for F.) Choose a parameter a ∈F. Since the vector space V is a
self-dual representation, there exists a non-degenerate, invariant contraction operation σ : V ⊗V →F. For
each n, choose n points on the boundary of a disk in the plane, and let Bn, the set of basis webs, be the set
of crossingless matchings of the n points. For example, if n is odd, Bn is empty, while B6 has the following
5 elements:
By convention, B0 has a single element, the empty disk. Let Wn, the web space, be the vector space of
formal linear combinations of elements of Bn with coeﬃcients in F.

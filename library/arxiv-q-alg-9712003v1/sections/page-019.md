---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-019
section_title: "Page 19"
section_number: null
pages: 19-19
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
are all 1-dimensional.
When q = 1, and for each of A2, B2, and G2, there exists a morphism Φ from
the unclasped combinatorial spider to the unclasped algebraic spider with the following property. If s a
generator of the strand set, then Φ(s) = Vs, and if T is a trivalent vertex of some type, then Φ(T ) is a
non-zero element in one of the above invariant spaces. We sketch the argument for the existence of Φ in the
A2 case (see Reference 9 for details): Pick any two non-zero elements x ∈InvA2(V ⊗3
+ ) and x∗∈InvA2(V ⊗3
−).
By counting dimensions of invariant spaces, each of the left sides of equations (2), (3), and (4) must be
some linear combinations of the right sides in the algebraic A2 spider, if x and x∗are denoted by the usual
trivalent vertices. But at the same time, a computation shows that the right sides are linearly independent
in the algebraic A2 spider, and that, up to normalization of x and x∗, the given coeﬃcients are the only ones
that respect this normalization. Thus, after rescaling, the invariant tensors x and x∗of Uq(A2) must satisfy
the relations of the combinatorial A2 spider, although perhaps with a diﬀerent choice of q. Another simple
computation shows that the choice of q is the same. Thus we can set Φ(T ) = x and Φ(T ∗) = x∗, if T and
T ∗are the trivalent vertices that generate A2.
Theorem 5.1. The morphism Φ from the combinatorial to the algebraic A2, B2, or G2 spider is surjective
when q = 1, and therefore for generic q.
This theorem is proved in Reference 9, but we give a more conceptual argument here:
Proof:
Let q = 1, let g be A2, B2, or G2, and let G be the compact, simply-connected Lie group whose
complexiﬁed Lie algebra is g. If s = s1 . . . sn is a string, deﬁne
Vs = Vs1 ⊗. . . Vsn.
In each case, the image X of Φ is some subspider of the algebraic spider of g. We interpret X as a category
of linear transformations between tensor products of fundamental representations. The category X contains
switching maps x ⊗y 7→y ⊗x, since they are the images of crossings under the map Φ. Moreover, each
EndX(Vs) is a semisimple algebra, by the following construction: We deﬁne the Hermitian adjoint w∗of
w ∈W(ss∗) by reﬂecting w about a vertical axis, taking the complex conjugate of all coeﬃcients, and, in
the A2 spider, reversing all orientations and signs:
−
+
−
+
−
+
+
−
+
−
+
−
The morphism Φ intertwines the combinatorial Hermitian adjoint with the usual Hermitian adjoint in the
algebraic spider. Since EndX(Vs) is closed under Hermitian adjoint, it must be semisimple.
The category X does not contain the kernels and co-kernels of its morphisms, but it may be completed
to a bigger category X ′, in which X is a full subcategory, by adding these vector spaces as new objects.
The category X ′ then satisﬁes the hypotheses of the Tannaka-Krein duality theorem [8, p. 177], and must
be the category of ﬁnite-dimensional representations of some compact group H. On the one hand, H ⊆G,
since everything in X ′ is invariant under G. On the other hand, H cannot be any bigger than G, because
for each choice of g, G is a maximal compact subgroup of the symmetry group of Φ(t) for a vertex t. (For
example, the symmetry group of a non-zero element of InvB2(V1 ⊗V1⊗V2) is sp(4, C), with maximal compact
subgroup Spin(5).) Therefore X ′ is equivalent to the representation category of U(g), and X coincides with
the algebraic g spider.
It is more diﬃcult to show that Φ is injective. We will prove this in Section 6 by demonstrating that the
clasped web spaces and the web spaces of the clasped algebraic spider have equinumerous bases. If this is
so for clasped web spaces, then it is also true for unclasped web spaces, which demonstrates that Φ is an
isomorphism between unclasped spiders. We can then deﬁne an internal clasp as Φ−1(π), where π is the
highest-weight projection from any strand in the algebraic g spider to itself. This completes the deﬁnition
of the clasped spiders, provided we verify the following lemma to show that Φ maps stitch to contraction.
Lemma 5.2. Suppose that s and t are strand types and w ∈W(st) is zero in the clasped web space W([s]t).
Then w is annihilated by an internal clasp of type [s].

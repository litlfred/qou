---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-013-modular-complexes-modular-orbifolds-and-special
section_title: "Modular complexes, modular orbifolds and special modular groups"
section_number: null
pages: 25-27
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
A simplex of the simplicial complex C? is of ﬁnite type if the set of all simplices of C? containing it is
ﬁnite. Here ? stands for A, X , or no label at all.
Deﬁnition 2.22 The reduced cluster complex C ∗
? is the union of ﬁnite type simplices of C?.
The reduced cluster complex is not a simplicial complex: cer tain faces of its simplices may not belong
to it. But it has a topological realization.
Theorem 2.23 Topological realizations of the reduced cluster complexes C ∗ and C ∗
A are homeomorphic
to manifolds.
Proof. We give a proof for the cluster complex C ∗ – the case of C ∗
A similar, and a bit simpler.
A simplicial complex is of ﬁnite type if it has has a ﬁnite number of simplices. According to the
Classiﬁcation Theorem [FZII] cluster algebras of ﬁnite typ e, i.e. the ones with the cluster complexes of
ﬁnite type, are classiﬁed by the Dynkin diagrams of type A,B,...,G 2. The cluster complex of type An
is a Stasheﬀ polytope. The cluster complexes corresponding to other ﬁnite type cluster algebras are the
generalized associahedra, or generalized Stasheﬀ polytopes [FZ].
We need the following crucial lemma.
Lemma 2.24 LetS′
i be a simplex of ﬁnite type in the cluster complex C. Then the set of all simplices
containing S′
i is naturally identiﬁed with the set of all faces of a generali zed Stasheﬀ polytope, so that
the codimension i simplices correspond to the i-dimensional faces.
Proof. Let Ii be the set of vertices of a top dimensional simplex Si of the simplicial complex C.
The exchange function ε is a function on Ii ×Ii. Let S′
i be a ﬁnite type simplex contained in the simplex
Si. Let I ′
i ⊂Ii be the subset of the vertices of S′
i. The set of top dimensional simplices of C containing
S′
i is obtained from the simplex Si as follows. Consider the seed deﬁned by the function ε′ with the
frozen variables parametrized by the subset I ′
i. Recall that this means that we do mutations only at the
vertexs of Ii −I ′
i. Since the simplex S′
i is ﬁnite type, it gives rise to a ﬁnite type cluster algebra. I ndeed,
since by the very deﬁnition ∆ is a subgroup of ∆ A, the simplicial complex C has more simplices than
CA. So if C is of ﬁnite type, CA is also of ﬁnite type. Therefore the matrix εij is non-degenerate by the
Classiﬁcation Theorem. So by Corollary 2.5 in our case CA =C. The corresponding cluster complex is
the generalized Stasheﬀ polytope corresponding to the Cart an matrix assigned to the exchange function
ε′ on the set ( Ii −I ′
i)2. It is a convex polytope [CFZ]. This proves the lemma.
Let us deduce the theorem from this lemma. Consider a convex p olyhedron P . Take the dual
decomposition of its boundary, and connect each of the obtai ned polyhedrons with a point inside of P
by straight lines. We get a conical decomposition of P . Let us apply this construction to the generalized
Stasheﬀ polytope. Then the product of the interior part of th e simplex S′
i and the deﬁned above conical
decomposition of the generalized Stasheﬀ polytope corresp onding to the exchange function ε′ on (Ii−I ′
i)2
gives the link of the interior part of the simplex S′
i. In particular a neighborhood of any interior point
of S′
i is topologically a ball. The theorem is proved.
Conjecture 2.25 The simplicial complex CX is of ﬁnite type if and only if C is of ﬁnite type.
Proposition 1.8 implies that Conjecture 2.25 is valid if |I −I0| = 2.
The cluster modular complex . Suppose that we have a decomposition of a manifold on simpli ces,
although some faces of certain simplices may not belong to th e manifold. Then the dual polyhedral
decomposition of the manifold is a polyhedral complex. Its t opological realization is homotopy equivalent
to the manifold.
Thanks to Theorem 2.23 the reduced cluster complex C ∗ is homeomorphic to a manifold. Therefore
the dual polyhedral complex for C ∗ is a polyhedral complex whose topological realization is ho motopy
equivalent to a manifold. This motivates the following two d eﬁnitions.
Deﬁnition 2.26 The cluster modular complex ˆM is the dual polyhedral complex for the reduced cluster
complexC ∗.
The modular orbifold . The cluster modular group Γ acts on C ∗, and hence on ˆM . The stabilizers of
points are ﬁnite groups.
Deﬁnition 2.27 The cluster modular orbifold M is the orbifold ˆM/ Γ .
The fundamental groupoid of a polyhedral complex P is a groupoid whose objects are vertices of P ,
and morphisms are homotopy classes of paths between the vert ices.
Theorem 2.28 The special modular groupoid ˆG is the fundamental groupoid of the cluster modular
orbifold M . The special modular group ˆΓ is the fundamental group of the orbifold M , centered at a
vertex of M
Proof. The morphisms in the fundamental groupoid of a polyhedral c omplex P can be described
by generators and relations as follows. The generators are g iven by the edges of P . The relations
correspond to the two dimensional cells of P . So to prove the theorem, we describe the 2-skeleton of
the polyhedral complex ˆM . We start from a reformulation of Lemma 2.24:
Corollary 2.29 Any cell of the polyhedral complex ˆM is isomorphic to the generalized Stasheﬀ polytope
corresponding to a Dynkin diagram from the Cartan-Killing c lassiﬁcation.
This implies the following description of the 2-skeleton of the polyhedral complex ˆM . The 1-skeleton
of ˆM is the quotient Tr /∆. Let us describe the 2-cells of ˆM . As was discussed in Section 2.5, if εij is
one of the following matrices
( 0 0
0 0
)
, ±
( 0 1
−1 0
)
, ±
( 0 1
−2 0
)
, ±
( 0 1
−3 0
)
(43)
then performing mutations at the vertexs i,j,i,j,i,... we get an ( h + 2)-gon, where h is the Coxeter
number of the Dynkin diagram of type A1 ×A1,A 2,B 2,G 2 respectively, i.e. h = 2, 3, 4, 6. These
(h + 2)-gons are called the standard (h + 2)-gons in ˆM . We get
Corollary 2.30 Any 2-cell of the polyhedral complex ˆM is a standard (h + 2)-gon, h = 2, 3, 4, 6.
Therefore the edges and 2-cells of the polyhedral complex ˆM match the generators and the relations
of the special modular groupoid from Deﬁnition 1.9. The theo rem is proved.
Remark. The vertices of the modular orbifold are parametrized by th e functions on the set I ×I up
to permutation equivalence obtained by mutations of an init ial exchange function εij. So the number
of cells is inﬁnite if and only if the absolute value of the clu ster function E is unbounded.
Hypothesis 2.31 The reduced cluster complex C ∗ (or, equivalently, the modular complex ˆM ) is simply
connected.
Hypothesis 2.31 is equivalent to the one that the canonical e pimorphism ˆΓ → Γ is an isomorphism. So
in the cases when it is satisﬁed we have a transparent descrip tion of the modular group Γ: all relations
come from the standard ( h + 2)-gons.
A cluster ensemble is of ﬁnite type if the cluster complex C is of ﬁnite type. Lemma 2.16 implies
that classiﬁcation of ﬁnite type cluster ensembles is the sa me as the one for cluster algebras. Hypothesis
2.31 is valid for cluster ensembles of ﬁnite type if and only i f |I| > 2. Indeed, in the ﬁnite type case
the cluster complex C is the boundary of a generalized Stasheﬀ polytope, which is a convex polytope
[CFZ]. So the topological realization of C is homeomorphic to a sphere.
Remark. Just the same way as we prove Theorem 2.23, Conjecture 2.25 i mplies that the topological
realization of the reduced cluster complex C ∗
X is homeomorphic to a manifold.

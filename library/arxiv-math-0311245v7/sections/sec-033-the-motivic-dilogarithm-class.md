---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-033-the-motivic-dilogarithm-class
section_title: "The motivic dilogarithm class"
section_number: null
pages: 54-56
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
The weight two motivic complexes. LetX (k) be the set of all codimension k irreducible subvari-
eties of X. Recall the tame symbol map
Res :
⋀ 2
Q(X)∗ − →
∏
Y ∈X(1)
Q(Y )∗; f ∧g ↦− →RestY
(
fvY (g)/gvY (f )
)
(95)
where vY (f ) is the order of zero of a rational function f at the generic point of an irreducible divisor
Y , and RestY denotes restriction to Y . The weight two motivic complex Γ(X; 2) of a regular irreducible
varietyX with the ﬁeld of functions Q(X) is the following complex of abelian groups:
Γ(X; 2) := B2(Q(X)) δ− →
⋀ 2
Q(X)∗ Res− →
∏
Y ∈X(1)
Q(Y )∗ div− →
∏
Y ∈X(2)
Z. (96)
where the ﬁrst group is in degree 1 and Res is the tame symbol ma p (95). If Y ∈ X (1) is normal, the
last map is given by the divisor div( f ) of f . If Y is not normal, we take its normalization ~Y , compute
div(f ) on ~Y , and then push it down to Y . The rational cohomology of this complex of groups is the
weight two motivic cohomology of the scheme X:
Hi(X, QM(2)) := HiΓ(X; 2) ⊗ Q.
The complex (96) is a complex of global sections of a complex o f acyclic sheaves in the Zariski topology.
We denote this complex of sheaves by Γ (2).
Background on equivariant cohomology . LetP be an oriented polyhedron, possibly inﬁnite. We
denote by V (P ) the set of its vertices. Suppose that we have a covering U = {Uv} of a scheme X by
Zariski open subsets, parametrized by the set V (P ) of vertices v of P . Then for every face F of P
there is a Zariski open subset UF := ∩v∈V (F )Uv. For every inclusion F1֒→F2 of faces of P there is
an embedding jF1,F2 : UF1֒→UF2. In particular there is an embedding jF : UF֒→X. So we get a
diagram of schemes {UF }, whose objects are parametrized by the faces of P , and arrows correspond to
codimension one inclusions of the faces.
Given a complex of sheaves F • on X, the diagram {UF } provides a bicomplex F •,•
U,P deﬁned as
follows. For any integer k ≥ 0, let F •,k
U,P be the following direct sum of the complexes of sheaves:
F •,k
U,P := ⊕F :codimF =k jF ∗jF ∗F •.
The second diﬀerential d2 : F •,k
U,P − → F•,k+1
U,P is a sum of restriction morphisms j∗
F1,F2 where codimF1 =k
and codimF2 =k + 1 with the signs reﬂecting the orientations of the faces of F .
Assume that a group Γ acts on X, and it acts freely on a contractible polyhedron P , preserving
its polyhedral structure. Moreover, we assume that for any γ ∈ Γ and any face F of P one has
γ(UF ) = Uγ(F ). Finally, let us assume that F • is a Γ-equivariant complex of sheaves on X. Then the
group Γ acts freely on the bicomplex F •,•
U,P . If the sheaves j∗
UF Fi are acyclic – this will be the case below
– then the Γ-equivariant hypercohomology of X with coeﬃcients in F • are computed as follows:
H ∗
Γ (X, F •) = H ∗
(
Tot(F •,•
U,P )Γ
)
. (97)
Here the right hand side has the following meaning: we take th e total complex of the bicomplex F •,•
U,P ,
take its subcomplex of Γ-invariants and compute its cohomol ogy. Formula (97) holds modulo N -torsion
if the group Γ acts on P with ﬁnite stabilisers, whose orders divide N .
The motivic dilogarithm class. The special cluster modular group ˆΓ acts on U. Let us apply the
above construction in the case when X = U and the cover U is given by (the images) of the cluster tori:
Deﬁnition 6.11 The second integral weight two ˆΓ -equivariant motivic cohomology group of U, denoted
H 2
bΓ (U, ZM(2)), is obtained by the construction of Section 5.4 in the followi ng situation:
1. The scheme X is U.
2. The group Γ is the special cluster modular group ˆΓ .
3. The polyhedral complex P is the modular complex ˆM to which we glue cells of dimension ≥ 3 to
make it contractible.
4. The complex of sheaves F • is the complex of sheaves Γ (2) on U.
Remarks. i) One easily sees from the construction that the group H 2
bΓ (U, ZM(2)) does not depend
on the choice of the cells of dimension ≥ 3 glued to the universal cover on M .
ii) One can not deﬁne the Hi
bΓ (U, ZM(2)) for i< 2 in a similar way using the complex (96), since it
computes only the rational, but not the integral motivic coh omology in the degree 1.
Theorem 6.12 There is a class W ∈H 2
bΓ (U, ZM(2)).
Proof. A construction of a cocycle representing a cohomology clas s on the right boils down to the
following procedure.
i) For each seed i exhibit a class W ∈ ⋀ 2 Q(U)∗ such that for every irreducible divisor D in U the
tame symbol of Wi at D vanishes.
ii) To any mutation i → i′ in ˆM ﬁnd an element
βi→i′ ∈B2(Q(U)) such that δ
(
βi→i′
)
=Wi −Wi′ (98)
iii) Prove that for any 2-dimensional cell of ˆM the sum of the elements (98) assigned to the oriented
edges of the boundary of this cell is zero.
Recall the element Wi ∈ ⋀ 2 Q(U)∗ assigned to a seed i, see (93). For a mutation µk : i → i′ set
βi→i′ := −2dk · {−Xk}2 ∈B2(Q(U)).
Then Proposition 6.3 is equivalent to (98). The 2-cells in ˆM are the standard ( h + 2)-gons. Therefore
we have to check the statement only for the cluster transform ations (16), which are given by ( h + 2)-fold
composition of the recursion (59). Therefore iii) reduces t o the following
Lemma 6.13 Let us deﬁne elements xi of a ﬁeld F by recursion (59). Then if the sequence {xi} is
periodic with the period h + 2, one has
h+2∑
i=1
di{−xi}2 = 0 in B2(F ) ⊗ Q, d i =
{ b i : even
c i : odd. (99)
Proof. Suppose that we have rational functions fi such that ∑ (1 −fi) ∧fi = 0. Then (see [G1]) if
there is a point a ∈F such that ∑ {fi(a)}2 = 0, then ∑ {fi(x)}2 = 0 for any x ∈F .
Formula (99) in the case A2 is equivalent to the famous ﬁve term relation for the dilogar ithm. In
the case A1 ×A1 it is the well known inversion relation 2( {x}2 + {x−1}2) = 0 in the group B2(F ). It
is easy to check using the recursion (59) that δ ∑ h+2
i=1 di{−xi}2 = 0 in ⋀ 2F ∗. (Modulo 2-torsion this
follows from Proposition 6.3). Specializing x1 = −1 in the G2 case we get
3{1}2 + {−x2}2 + 3{1 +x2}2 + {x2
2}2 + 3{1 −x2}2 + {x2}2 + 3{1}2 + {0}2.
Specializing further x2 = 0 we get 12 {1}2 + 4{0}2 = 0. The B2 case is similar. The lemma and hence
the theorem are proved.
Exercise. The lemma asserts that the element on the left of (99) can be p resented as linear
combinations of the ﬁve term relations. Write them down in th e B2 and G2 cases.
Corollary 6.14 Let us deﬁne elements xi ∈ C by recursion (59). Then one has
h+2∑
i=1
diL2(−xi) = 0. (100)
Proof. Follows from Lemma 6.13 and and the ﬁve-term functional equ ation for the dilogarithm.
Corollary 6.15 A path α : i → j in ˆG provides an element βα ∈B2(C) such that δ(βα) = Wi −Wj.
Proof. Decomposing the path α as a composition of mutations i = i1 → i2 →... → in = j, set
βα :=
n−1∑
i=1
βii→ii+1 ∈B2(C).
The relations in the groupoid ˆG are generated by the ones corresponding to the standard ( h + 2)-gons.
Thus Lemma 6.13 implies that this element does not depend on t he choice of a decomposition. It
evidently satisﬁes formula (98). The corollary is proved.

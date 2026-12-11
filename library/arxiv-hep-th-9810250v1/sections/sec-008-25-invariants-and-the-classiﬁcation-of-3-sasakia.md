---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-008-25-invariants-and-the-classiﬁcation-of-3-sasakia
section_title: "Invariants and the Classiﬁcation of 3-Sasakian Structures"
section_number: 2.5
pages: 17-20
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
We consider the question of equivalence of 3-Sasakian manifolds. A 3-Sasakian struc-
ture {ξa, ηa, Φa}3
a=1 on a manifold (S, g) is determined completely by the metric g and
the characteristic vector ﬁelds ξa.
Definition 2.5.1: Two 3-Sasakian manifolds (S, g) and (S′, g′) are said to be isomorphic
if there exist a diﬀeomorphism F : S−−→S′ and an φ ∈Sp(1) such that F ∗g′ = g and
´ξa = (Adφ)∗F∗ξa, where Ad denotes the adjoint action of Sp(1) on its Lie algebra sp(1).
17
In practice we shall always choose a basis ´ξa of the 3-Sasakian structure on S′ so
that F∗ξa = ´ξa. Now given such a diﬀeomorphism F : S−−→S′ it is clear that the corre-
sponding foliations are F-related, that is that F∗F1 = F′
1 and F∗F3 = F′
3. This induces a
commutative diagram of orbifold diﬀeomorphisms
2.5.2
S
F
−−→
S′
y
y
Z
F1
−−→
Z′
y
y
O
F3
−−→
O′.
This implies that if Lx is the leaf of F3 at x ∈O, then F(Lx) is the leaf at F3(x) ∈O′,
that is, L′
F3(x) = F(Lx). Let G(L) denote the leaf holonomy group of the leaf L. Then we
have G(L′
F3(x)) ≈G(Lx). More generally let G(S) denote the holonomy groupoid [Moo-
Sch] of the foliation F3, that is the set of triples (x, y, [α]) where x, y ∈S lie on the same
leaf Lx of F3 and [α] is the holonomy equivalence class of all piecewise smooth paths
from x to y lying in Lx. Multiplication in the groupoid G(S) is deﬁned on pairs of triples
(x, y, [α]), (x′, y′, [α′]) precisely when y = x′ and then (x, y, [α])·(x′, y′, [α′]) = (x, y′, [α′α]).
Furthermore, the subgroup of triples (x, x, [α]) with x ﬁxed is identiﬁed with the holonomy
group G(Lx). With this structure, G(S) is a locally compact topological groupoid [Moo-
Sch]. (Actually G(S) is a smooth manifold of dimension 4n + 6 but we do not use this
here). We have
Proposition 2.5.3: Let F : S−−→S′ be an isomorphism of 3-Sasakian manifolds. Then
F induces an isomorphism F∗: G(S)−−→G(S′) of topological groupoids.
The groupoid G(S) will be studied in a forthcoming work. For now we are interested
in the unordered list (Γ1, Γ2, · · ·) of holonomy groups in G(S) up to abstract isomorphism.
This list is ﬁnite if S is complete and it provides important invariants of a 3-Sasakian
manifold. Since the leaves of the foliation F3 are all spherical space forms, the groups Γi
are all either subgroups of Sp(1) or all subgroups of SO(3), depending on whether the
Marchiafava-Romani class ε of the quaternionic K¨ahler orbifold O is 0 or 1, respectively.
Notice that it follows from its deﬁnition and 2.5.2 above that the class ε is an invariant
of the 3-Sasakian structure on the manifold S. Indeed, ε can be identiﬁed with a certain
secondary characteristic class of the foliation F3. Thus, the Marchiafava-Romani class
splits the isomorphism classes S of 3-Sasakian manifolds into the disjoint union S0 + S1
depending on whether ε is 0 of 1. A further rough classiﬁcation scheme is given by
Definition 2.5.4: S is said to be:
(1) regular if all the Γi are the identity.
(2) of cyclic type if all the Γi are cyclic.
(3) of dihedral type if all the Γi are either cyclic or dihedral or binary dihedral with at
least one Γi non-Abelian.
(4) of polyhedral type if at least one of the Γi is one of the polyhedral groups, tetrahedral,
octahedral, or icosahedral (or the corresponding binary double covers) groups.
18
The deﬁnition of regular here coincides with that of Deﬁnition 1.2.8. In general 3-
Sasakian dimension 4n+3 the only known examples of 3-Sasakian manifolds of polyhedral
or dihedral type are the spherical space forms Γ\S4n+3 and Γ\RP4n+3, where Γ is a binary
polyhedral or a binary dihedral group in the ﬁrst case and a polyhedral or a dihedral group
in the second. The action is that induced by the diagonal action of Γ on the quaternionic
vector space Hn+1. However, in dimension 7 there exist 3-Sasakian manifolds of dihedral
or polyhedral type [B-G 3, G-Ni] which are not spherical space forms. All other known
non-regular 3-Sasakian manifolds are of cyclic type and are discussed in detail in Section
7. The following is essentially due to Salamon:
Theorem 2.5.5: Let S be a complete regular 3-Sasakian manifold with ε = 0. Then
S ≃S4n+3 or RP4n+3.
For more results about regular 3-Sasakian manifolds see Section 4.4 below. Next we
consider an important inﬁnitesimal rigidity result. In the regular case this rigidity is a
simple consequence of the results of LeBrun [Le 2] and Nagatomo [N] (see [G-Sal]). In the
general case it was recently proved by Pedersen and Poon [Pe-Po 2].
Theorem 2.5.6: Complete 3-Sasakian manifolds are inﬁnitesimally rigid.
Outline of Proof: The deformation theory of 3-Sasakian manifolds is tied to the de-
formation theory of hypercomplex manifolds studied previously in [Pe-Po 1]. Let S be a
complete 3-Sasakian manifold. Then the compact manifold S1×S has a natural hypercom-
plex structure [B-G-M 2]. Thus, its twistor space W is compact and ﬁbers holomorphically
over CP1. Moreover, there is a holomorphic foliation on W whose leaves are elliptic Hopf
surfaces, and whose space of leaves is the twistor space Z associated to S. The geome-
try of the corresponding deformation theory is as follows. Deformations (St, gt) of the
3-Sasakian structure (S0, g0) on S correspond to deformations of the hypercomplex struc-
ture on S1 ×S of the form S1 ×St. In turn these deformations correspond to deformations
of the holomorphic ﬁbration p : W−−→CP1. Thus, there are natural projections:
2.5.7
W
p ւ
ց Φ
CP1
Z,
where each ﬁber of p is a divisor in W diﬀeomorphic to S1×S and Φ is an orbifold submer-
sion whose leaves are elliptic Hopf surfaces. Now the product map p × Φ : W−−→CP1 × Z
is an orbifold submersion whose leaves are elliptic curves. The diﬀerential of p×Φ induces
the exact sequence of sheaves
0−−→OW −−→ΘW −−→Φ∗ΘZ ⊕p∗ΘCP1−−→0,
where OW denotes the structure sheaf of W and Θ denotes the holomorphic tangent sheaf.
Then using standard techniques together with the Kodaira-Baily vanishing theorem and
the orbifold version of the Akizuki-Nagano vanishing theorem, Pedersen and Poon show
that the virtual parameter space for 3-Sasakian deformations lies in
H0(Z, OZ) ⊗H1(F, OF) ⊕H0(Z, ΘZ) ⊗H1(F, OF)
2.5.8
⊕H1(Z, ΘZ) ⊗H0(F, OF ) ⊕H1(W, p∗ΘCP1),
19
where F is the generic elliptic Hopf surface S1 × Sp(1). One then analysis each sum-
mand of 2.5.8 to show that there are no 3-Sasakian deformations. For example, possible
deformations lying in the last summand vanish by results of Horikawa, while 3-Sasakian
deformations lying in the second and third summands must preserve the complex contact
structure on Z. There are no such deformations in the third summand by the Kodaira-
Baily vanishing theorem. Elements in the second summand correspond to complex contact
transformations that are invariant under the U(1) × U(1) action coming from a discrete
quotient of the C∗principal action on L, and there are no such elements. Finally, elements
of the ﬁrst summand correspond to scale changes in the S1 factor of S1 × Sp(1) and these
hypercomplex deformations do not come from 3-Sasakian ones.
While this theorem says that there is no “inﬁnitesimal moduli”, there may well be
discrete moduli of 3-Sasakian structures. Indeed, we believe that the work of Kruggel’s
[Kru 3] can be used with the aid of a computer to construct distinct 3-Sasakian structures
on the same manifold. See Remark 7.4.9 below.

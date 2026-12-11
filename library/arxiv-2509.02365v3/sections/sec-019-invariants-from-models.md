---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-019-invariants-from-models
section_title: "Invariants from models"
section_number: null
pages: 25-27
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
24
15
Such Hopf algebras are called involutive.
Uω(sl2) is not involutive.
where i 7→vi is a basis of V and i 7→vi is the dual basis. The standard identiﬁcation
πV (x) = (f 7→f(v))
is a pivotal structure on Vect, so the downward maps are
ev↓
V : v ⊗f 7→f(v)
coev↑
V : 1 7→
X
i
vi ⊗vi
For quantum invariants we want to work instead in the category H -mod of ﬁnite-dimensional
modules over a Hopf algebra H over C. If V is a H-module the dual space is V ∗= HomC(V, C)
with H-action
h · f : v 7→f(S(h) · v)
where the antipode S is part of the data of H. In general
v 7→(f 7→f(v))
will not be a map of H-modules V →V ∗∗because we may not have S2 = id.15
Deﬁnition 3.7. An invertible element ϖ ∈H is called a pivot if
ϖhϖ−1 = S2(h)
for all h ∈H. For V an H-module we deﬁne
(3.2)
πV : V →V ∗∗, v 7→(f 7→f(ϖv))
It is an instructive exercise to work out that πV is a map of H-modules, and more generally to
verify the example below:
Example 3.8. If ϖ is a pivot for H, then the maps (3.2) deﬁne a pivotal structure on H -mod. The
induced evaluation and coevaluation maps are
ev↑
V : f ⊗v 7→f(v)
ev↓
V : v ⊗f 7→f(ϖv)
coev↑
V : 1 7→
X
i
vi ⊗vi
coev↓
V : 1 7→
X
i
vi ⊗ϖ−1vi
3.3. Invariants from models
Deﬁnition 3.9. A pre-model F of T valued in a pivotal category C is the minimal data needed to
interpret a colored tangle diagram D of T as a morphism of C. It consists of a family F(g, u) of
objects C indexed by a log-decorated matrix g and a shadow color u and a family of invertible
morphisms between them:
F


g1
g2
g1
g4
u


: F(g1, u) ⊗F(g2, g1u) →F(g4, u) ⊗F(g1, g4u)
A pre-model deﬁnes a morphism F(D, µ) of C for any colored diagram D in the standard way:
1. Put the diagram in Morse position (which can be done without applying any Reidemeister
moves, i.e. by planar isotopy).
3. Invariants from models of T
25
1
2
3
4
=
1
3
2
4
Figure 11: Braidings that are not oriented left-to-right are determined by rotation (via planar
isotopy) and the pivotal structure.
2. Positively-oriented points and segments are assigned the objects F(g, u).
3. Using the pivotal structure we assign negatively-oriented points and segments the appropriate
dual modules and assign caps and cups are the evaluation and coevaluation morphisms.
4. Left-to-right braidings are assigned the braiding maps and their inverses, while the other
braiding maps are determined by the pivotal structure as in Figure 11.
This assignment is compatible with composition, or more formally is functorial and preserves
tensor products. Because T is a 2-category we need to state this slightly diﬀerently:
Deﬁnition 3.10. The delooping BC of a monoidal category C is a 2-category with
objects a unique object •
1-morphisms the objects V of C viewed as maps • →•
1-morphism composition of V, W : • →• is their tensor product V ⊗W.
2-morphisms the morphisms f : V →W of C (linear maps intertwining the H-action)
2-morphism composition composition ◦of functions
The relationships between ⊗and ◦are a special case of the distributive laws for a 2-category.
Lemma 3.11. Any pre-model F with values in C deﬁnes a 2-functor F : T →BC.
⌟
Deﬁnition 3.12. An object V of a monoidal category C is regular [Bla+20, Section 4.1] if for all
objects X, Y of C the maps
Hom(X, Y ) →Hom(V ⊗X, V ⊗Y ), f 7→idV ⊗f
(3.3)
Hom(X, Y ) →Hom(X ⊗V, Y ⊗V ), f 7→f ⊗idV
(3.4)
are injective. In other words V is regular if tensoring with it is injective on morphisms.
Deﬁnition 3.13. We say a pre-model F of T valued in C is a model if
1. the values of F on colored points are regular objects of C, and
2. the morphism assigned by F to any of the Reidemeister move diagrams of Figure 7 is the
identity map.
3. Invariants from models of T
26
[Eti+15] P. Etingof, S. Gelaki, D. Nikshych, and
V. Ostrik, Tensor categories. doi
Corollary 3.14. For any model F of T and colored isotopic diagrams D and D′
F(D) = F(D′).
Furthermore if D is a link diagram then F(D) is gauge invariant.
⌟
Proof. By Theorem 2.21 D and D′ are linked by a stabilization, a sequence of admissible Reide-
meister moves, and a (de)stabilization. We have
F(I ⨿D) = F(I ⨿D′)
because F is invariant under admissible Reidemeister moves, and then regularity implies
F(D) = F(D′).
The second claim follows from a simpler version of the argument in Theorem 3.18 below.
Given two tensor categories C1, C2 over C one can take their (Deligne) tensor product C1 ⊠C2
[Eti+15, Section 1.11]. We need two cases:
• If each Ci = Hi -mod is the category of representations of a Hopf algebra Hi then C1⊠C2 =
H1 ⊗C H2 -mod.
• In particular for any C we have C ⊠Vect = C.
A similar operation applies to models, and this tensor product is useful when studying the relation-
ship to the torsion in Section 8.
Deﬁnition 3.15. If F1 and F2 are models valued in categories C1, C2 their tensor product F1 ⊠F2
is the model valued in C1 ⊠C2 whose value on points is
(F1 ⊠F2)(g, u) := F1(g, u) ⊠F2(g, u)
and similarly for the braidings. The trivial model 1 sending every point to C and every crossing to
the identity map is the unit for ⊠, and a model F is invertible if there is a G with F ⊠G equivalent
to 1.
Both Iψ and the cocycle invariants Fϕ of Section 3.5 below are invertible models. In general
Zψ
N is not invertible, but we explain in Section 5.4 that Zψ
1 and Iψ are inverse models.

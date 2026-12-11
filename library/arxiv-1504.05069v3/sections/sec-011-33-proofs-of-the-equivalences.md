---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-011-33-proofs-of-the-equivalences
section_title: "Proofs of the equivalences"
section_number: 3.3
pages: 26-29
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
Remark 3.16. Recall that the universal R-matrix for glN gives a braiding on glN-Modes as
follows (see e.g. [29, Chapter XI, Sections 2 and 7]). For any pair of Uq(glN)-modules V,W
in glN-Modes let PermV,W : V⊗W→W⊗V be the permutation PermV,W (v⊗w) = w⊗v
and deﬁne βR
V,W = PermV,W◦R. We scale βR
V,W as follows:
˜βR
V,W =q−kl
NβR
V,W
SUPER q-HOWE DUALITY AND WEB CATEGORIES 27
whenever V and W are exterior or symmetric power Uq(glN)-modules of exponent k and l
respectively. This induces a scaling ˜βR
V,W ofβR
V,W for all Uq(glN)-modulesV,W ∈ glN-Modes.
Then (glN-Modes, ˜βR
·,·) is a braided monoidal category.
The goal of this subsection is to ﬁnally prove our main theorems. To this end, we extend
(3-6) to a diagram
(3-8)
˙Uq(glm|n)
Φm|n
su //
Υm|n
su ’’
glN-Modsort
es
  ιalg // glN-Modes
N-Websort
gr
Γsort
N
OO
 
ιdia
//N-Webgr
ΓN
OO
where ιalg and ιdia are the evident inclusions of full subcategories. We will deﬁne the functor
ΓN such that the diagram (3-8) commutes.
Deﬁnition 3.17. (The diagrammatic presentation functor ΓN) We deﬁne a functor
ΓN : N-Webgr→ glN-Modes as follows.
• On objects: Γ N sends an object ⃗k∈XL ofN-Webgr to the tensor product of exterior
and symmetric powers of CN
q speciﬁed by the entries of ⃗k: green and red integers
encode exterior and symmetric powers respectively, and a black entry 1 corresponds
to CN
q itself.
• On morphisms: For an object ⃗k∈XL letw(⃗k)∈SL be a shortest length permutation
that sorts green integers in ⃗k to the left of red integers. We deﬁne Γ N on an arbitrary
web u ∈ HomN-W ebgr(⃗k,⃗l) by pre-composing and post-composing with elementary
crossings and the universal R-matrix intertwiners:
ΓN(u) = ( ˜βR
w(⃗l))−1◦ Γsort
N (β•
w(⃗l)◦u◦ (β•
w(⃗k))−1)◦ ˜βR
w(⃗k).
Clearly, ΓN restricts to Γ sort
N . 3
Lemma 3.18. ΓN : N-Webgr→ glN-Modes is a monoidal functor making (3-8) commutative.
Proof. By Lemma 3.12 and the fact that β•
·,· and ˜βR
·,· are braidings (see Proposition 2.22
and Remark 3.16), we see that Γ N is well-deﬁned. That Γ N is monoidal and makes (3-8)
commutative is clear from its construction. □
Proposition 3.19. The functor ΓN : (N-Webgr,β•
·,·) → (glN-Modes, ˜βR
·,·) is a functor of
braided monoidal categories.
Proof. By Lemma 3.18, it remains to verify
ΓN(β•
⃗k⊗⃗l) = ˜βR
ΓN(⃗k),ΓN(⃗l), for all objects ⃗k,⃗l of N-Webgr.
The green–red symmetry and the fact that the mixed crossings are deﬁned via the monochro-
matic crossings, together with Corollary 2.24, reduce this problem to the situation studied in
[3, Theorem 6.2.1 and Lemma 6.2.2]. It remains to show
ΓN(βg
1,1) = ΓN(βr
1,1) = Γsort
N (βg
1,1) = Γsort
N (βr
1,1) = ˜βR
CNq ,CNq
.
28 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
This follows since Γ sort
N (βg
1,1) = Γsort
N (βr
1,1) acts on
CN
q ⊗ CN
q ∼=
⋀2
q(CN
q )⊕ Sym2
q(CN
q )
as−q−1 on the ﬁrst summand and as q on the second (see Example 2.18). □
Theorem 3.20. (The diagrammatic presentations ) The functor
ΓN : (Mat(N-Webgr),β•
·,·)→ (glN-Modes, ˜βR
·,·)
is an equivalence of braided monoidal categories.
Proof. By Proposition 3.19, ΓN extends to a braided monoidal functor on the additive closure
and it remains to show that Γ N is essentially surjective, full and faithful.
Essentially surjective. This follows directly from the deﬁnitions. See also Remark 3.14.
Full and faithful. As before, it suﬃces to verify this on morphisms between objects of
the form ⃗k∈XL. Consider the commuting diagram
glN-Modsort
es glN-Modes
ωRoo
N-Websort
gr
Γsort
N
OO
N-Webgr
ΓN
OO
ω•
oo
where ωR and ω• are the functors that order f ∈ HomglN-Modes(ΓN(⃗k), ΓN(⃗l)) and webs
u∈ HomN-W ebgr(⃗k,⃗l) by using the R-matrix braiding ˜βR
·,· and the braiding β•
·,· respectively,
via a permutation of shortest length. Since sorting is invertible we get:
dim(HomglN-Modes(ΓN(⃗k), ΓN(⃗l))) = dim(HomglN-Modsort
es
(Γsort
N (ω•(⃗k)), Γsort
N (ω•(⃗l))))
= dim(HomN-W ebsort
gr
(ω•(⃗k),ω•(⃗l)))
= dim(HomN-W ebgr(⃗k,⃗l)),
where the second equality follows from Proposition 3.15. □
Remark 3.21. For now we restrict ourselves to working with webs with only upward-oriented
edges. Downward-oriented edges, as for example in [3], can be used to represent the duals of
the Uq(glN)-modules
⋀k
q CN
q and Syml
qCN
q . With respect to such an enriched web calculus, the
statement of Theorem 3.20 extends to an equivalence of pivotal categories, see [23, Section 6]
and Remark 5.12.
Let ˇH denotes the monoidal, Cq-linear category obtained from the collection H∞(q) of
Iwahori–Hecke algebras as follows. The objects e,e′ of ˇH are tensor products of Iwahori–
Hecke algebra idempotents corresponding to ecol(λ) and erow(λ) (as in Deﬁnition 2.26) under
the isomorphism in Lemma 2.25. The morphism spaces are given by Hom ˇH(e,e′) =e′H∞(q)e.
The category ˇH is braided with braiding ˜βH
·,· induced from H∞(q).
Theorem 3.22. (The diagrammatic presentation ) For large N the functors ΓN stabilize
to a functor
Γ∞ : (Mat(∞-Webgr),β•
·,·)→ (Mat( ˇH), ˜βH
·,· ),
which is an equivalence of braided monoidal categories.
SUPER q-HOWE DUALITY AND WEB CATEGORIES 29
Proof. By Schur–Weyl duality (2-14) and by the construction of the categories N-Webgr as
quotients of∞-Webgr, we have quotient functors πN
∞ and πN for N∈ Z≥0 such that
(3-9)
Mat( ˇH) πN
// glN-Modes
Mat(∞-Webgr)
πN
∞
//
Γ∞
OO
Mat(N-Webgr)
ΓN
OO
commutes. Here the functor Γ∞ is an idempotented version of the inverse of the isomorphism
Φ∞
qSW from Lemma 2.25.
Fix two objects⃗k∈XL and⃗l∈XL of∞-Webgr and suppose thatN is greater than the sum
of the integer values of the entries of⃗k (ignoring their colors). Then, by (2-14), Theorem 3.20,
the commutativity of (3-9) and the fullness of πN
∞, we have
dim(Hom ˇH(Γ∞(⃗k), Γ∞(⃗l))) = dim(HomglN-Modes(πN(Γ∞(⃗k)),πN(Γ∞(⃗l))))
= dim(HomN-W ebgr(πN
∞(⃗k),πN
∞(⃗l)))
= dim(Hom∞-W ebgr(⃗k,⃗l)).
Γ∞ is clearly essentially surjective and a braided monoidal functor and the theorem follows.□

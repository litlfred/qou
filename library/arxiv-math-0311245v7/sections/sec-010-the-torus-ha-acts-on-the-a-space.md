---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-010-the-torus-ha-acts-on-the-a-space
section_title: "The torus HA acts on the A-space"
section_number: null
pages: 20-21
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Consider the right kernel of the form [ ∗, ∗]:
KerR[∗, ∗] := {l ∈ Λ | [v,l ] = 0 for any v ∈ Λ }. (33)
Given a seed i, there is an isomorphism
KerR[∗, ∗] =


{βj} ∈ ZI ∼= Λ |
∑
j∈I
εijβj = 0 for any i ∈I


.
Recall the map δi, see (18). Thanks to Lemma 1.11, the lattice
KA :=δi(KerR[∗, ∗]) ⊂ Λ ∨ (34)
does not depend on the choice of i. It is, of course, isomorphic to the lattice Ker R[∗, ∗].
Let HA be the torus with the group of cocharacters (34). Observe tha t the lattice Λ ∨ is the group
of cocharacters of the torus AΛ . Thus the homomorphism
KA × Λ ∨ − →Λ ∨
given by action of the lattice K A on the lattice Λ ∨ gives rise to a homomorphism of tori
HA × AΛ → A Λ, χ β(t) × (a1,...,a n) ↦− →(tβ1a1,...,t βnan), (35)
where χβ : Gm →HA is the cocharacter assigned to β.
Lemma 2.10 a) The maps (35) glue into an action of the torus HA on the A-space.
b) The projection p : A − → X is the factorization by the action of the torus HA. Moreover, there is
an “exact sequence”:
A
p
− → X θ− →HX − →1, Imp =θ−1(1).
Proof. a) Taking into account the decomposition of the mutations, the claim amounts to the
commutativity of the following diagram:
HA × AΛ − → A Λ
Id ↓µ♯
k ↓µ♯
k
HA × AΛ − → A Λ
The coordinate Ak under the composition of the right and top arrows transforms as follows:
Ai ↦− →Ai(1 +p∗Xk)−δik ↦− →tβiAi(1 +p∗Xk)−δik.
The other composition gives the same. Indeed, since ∑
jεkjβj = 0, the transformation Aj ↦− →tβjAj
does not change expression (25). So the two way to compute the transformation of the coordinate Ak
in the diagram lead to the same result.
b) Clear. The lemma is proved.
Lemma 2.11 There is a canonical isomorphism HA ⊗ Q =HX ⊗ Q.
Proof. This just means that (Ker R[∗, ∗] ⊗ Q)∨ = KerL[∗, ∗] ⊗ Q.
Remark. Observe that Ker R[∗, ∗] = KerL[∗, ∗]t. There is a canonical isomorphism
X∗(HA) = X ∗(HX ∨). (36)
Indeed, both abelian groups are identiﬁed with Ker R[∗, ∗]. It plays an essential role in Section 4.
Lemma 2.12 There are canonical group homomorphisms
Γ − →Aut (KerL[∗, ∗]), Γ − →Aut (KerR[∗, ∗]).
Proof. Clear from the very deﬁnition.

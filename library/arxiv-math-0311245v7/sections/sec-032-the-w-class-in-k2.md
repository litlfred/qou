---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-032-the-w-class-in-k2
section_title: "The W– class in K2"
section_number: null
pages: 52-54
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Recall that a seed i provides cluster coordinates {Ai} on A. Set
Wi :=
∑
i,j∈I
~εij ·Ai ∧Aj ∈
⋀ 2
Q(A)∗, ~εij :=diεij. (93)
Let us consider a map
π : A − → X × A
given as a composition
A֒A × A
p⊗Id
− → X × A.
Here the ﬁrst map is the diagonal map, and the second is the map p on the ﬁrst factor.
Lemma 6.2 The element Wi is the projection of π∗Pi to ⋀ 2 Q(A)∗.
Proof. One can write the element Wi as follows:
Wi =
∑
i∈I
di ·Ai ∧p∗Xi. (94)
Indeed, ∑
i,j∈I
~εij ·Ai ∧Aj =
∑
i,j∈I
di ·Ai ∧Aεij
j =
∑
i∈I
di ·Ai ∧p∗Xi.
Lemma follows immediately from this.
Proposition 6.3 Letµk : i → i′ be a mutation. Then one has
µ∗
kWi′ −Wi = −2dk ·p∗
(
(1 +Xk) ∧Xk
)
= −2dk ·δ{−p∗Xk}2.
Proof. Follows from Basic Lemma 6.1 and Lemma 6.2.
Corollary 6.4 The element
W =
∑
i,j∈I
~εij · {Ai,Aj } ∈ K2(Q(A))
does not depend on the choice of the cluster coordinate syste m {Ai}.
Proof. Observe that 2 · (1 +x) ∧x = 2 · (1 − (−x)) ∧ (−x) is twice a Steinberg relation.
Corollary 6.5 The 2–form
Ω =
∑
i,j∈I
~εij ·d logAi ∧d logAj
does not depend on the choice of cluster coordinates {Ai}.
Lemma 6.6 The element W is lifted from U, i.e. one has W ∈p∗ ⋀ 2 Q(U)∗.
Proof. This is equivalent to the following. Let {bj} be a set of integers such that ∑
jεijbj = 0.
Then replacing Ai byλbiAi we do not change the class Wi. Let us check this claim. We have, using the
skew symmetry of εij:
∑
i,j∈I
~εij · (λbiAi) ∧ (λbjAj) −
∑
i,j∈I
~εij ·Ai ∧Aj = 2
∑
i∈I
∑
j∈I
~εijbj ·Ai ∧λ = 0.
The last equality follows from the condition ∑
j ~εijbj = 0, which is equivalent to ∑
jεijbj = 0. The
lemma is proved.
A cluster coordinate Ak provides a valuation vAk of the ﬁeld Q(A) given by vAk (Aj) = δjk .
Lemma 6.7 The element W has zero tame symbol with respect to the valuation vAk.
Proof. The tame symbol for the valuation vAk equals to
∏
j∈I
Aeεkj
j =
(∏
j∈I
Aεkj
j
)dk
=p∗Xdk
k .
One has 1 + Xk = (A+
k + A−
k )/A−
k =AkA′
k/A−
k. Thus 1 + Xk = 0 if Ak = 0. The lemma is proved.
Remark. Over local ﬁelds . The K2-classW has the following amusing application. Let F be a local
ﬁeld. Let µF be the group of roots of unity contained in F . Let α :K2(F ) − →µF be the norm residue
symbol ([Mi], ch. 15). It is a (weakly) continuous function o n F ×F ([Mi], ch. 16). Clearly there is a
restrictioni∗
xW ∈K2(F ) of W to any F -pointx of the union of the cluster tori. So we get a continuous
function
hF : A(F ) − →µF ; x ∈ A(F ) ↦− →α(i∗
xW ) ∈µF.
If F = R, we get a continuous function hR : A(R) − →Z/2Z. Its value on A(R>0) is +1.
Lemma 6.8 The action of the torus HA on the space A preserves the class W in K2. The orbits of
this action coincide with the null-foliation of the 2-form Ω .
Proof. Follows from the very deﬁnitions and Lemma 1.5.
Corollary 6.9 The symplectic structure on the positive space U provided by the form Ω on the space
A coincides with the symplectic structure induced by the Pois son structure on the space X .
Proof. This is an immediate consequence of Lemma 1.5, Proposition 2.9, and Lemma 6.8.
A degenerate symplectic structure on the space of real tropi cal A-space. Let {ai} be the coordinates
corresponding to a seed i. Consider the 2-form ω := ∑
i,j∈I ~εijdai ∧daj on the space A(Rt). Since
mutations are given by piece-wise linear transformations, it makes sense to ask whether this form is
invariant under mutations. The following easy Lemma follow s from Proposition 6.3.
Lemma 6.10 The form ω does not depend on the choice of a cluster coordinate system.
So the 2-form ω provides the real tropical space A(Rt) with a degenerate symplectic structure invariant
under the modular group.

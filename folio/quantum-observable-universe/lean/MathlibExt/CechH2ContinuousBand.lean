/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CechGerbe
import MathlibExt.CechChernClass
import MathlibExt.CechNerveNormalize
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.Order
import Mathlib.Topology.PartitionOfUnity

/-!
# Čech `H²` with a continuous abelian band vanishes on a cover of dimension two

Let `X` be a normal paracompact space with an open cover `U` such that any four distinct members
have empty intersection. Let `G` be a commutative topological group with a continuous homomorphism
`e : E → G` from a real topological vector space, and suppose that every continuous `G`-valued
function on a triple intersection of distinct members has a continuous logarithm along `e`. Then
the Čech group `H²(U, C(-, G))` is trivial (`class_eq_one`).

With `e = exp : ℂ → ℂˣ` this is the vanishing used in `prf:yekutieli-lifting` for the band of
nowhere-zero continuous functions on a closed surface, computed on a cover. The proof replaces the
two inputs of the exponential sequence: `Ȟ³(U, ℤ) = 0` by the absence of quadruple intersections,
and `Ȟ²(U, 𝒪) = 0` by averaging with a partition of unity. That a closed surface has such a cover
is a hypothesis here.

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace NerveNormalize

namespace CentralExtension.Cech

section Alternating

variable {I E : Type} [LinearOrder I] [AddCommGroup E]

/-- The alternating function on triples with the values `l i j k` for `i < j < k`. -/
def altExtend (l : I → I → I → E) (i j k : I) : E :=
  if i < j then
    if j < k then l i j k else if k < i then l k i j else if i < k ∧ k < j then -l i k j else 0
  else if j < i then
    if i < k then -l j i k else if k < j then -l k j i else if j < k ∧ k < i then l j k i else 0
  else 0

lemma altExtend_swap_left (l : I → I → I → E) (i j k : I) :
    altExtend l j i k = -altExtend l i j k := by
  unfold altExtend
  rcases lt_trichotomy i j with h | h | h <;> rcases lt_trichotomy j k with h' | h' | h' <;>
    rcases lt_trichotomy i k with h'' | h'' | h'' <;>
    first | (exfalso; order) | simp_all [lt_asymm]

lemma altExtend_swap_right (l : I → I → I → E) (i j k : I) :
    altExtend l i k j = -altExtend l i j k := by
  unfold altExtend
  rcases lt_trichotomy i j with h | h | h <;> rcases lt_trichotomy j k with h' | h' | h' <;>
    rcases lt_trichotomy i k with h'' | h'' | h'' <;>
    first | (exfalso; order) | simp_all [lt_asymm]

lemma altExtend_diag_left (l : I → I → I → E) (i k : I) : altExtend l i i k = 0 := by
  simp [altExtend]

lemma altExtend_diag_right (l : I → I → I → E) (i j : I) : altExtend l i j j = 0 := by
  unfold altExtend
  rcases lt_trichotomy i j with h | rfl | h <;> simp_all [lt_asymm]

lemma altExtend_diag_outer (l : I → I → I → E) (i j : I) : altExtend l i j i = 0 := by
  rw [altExtend_swap_right, altExtend_diag_left, neg_zero]

/-- When one of the four indices repeats, an alternating function is a cocycle. -/
lemma altExtend_cocycle (l : I → I → I → E) {m i j k : I}
    (h : m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k) :
    altExtend l m i j + altExtend l m j k - altExtend l m i k = altExtend l i j k := by
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl
  · simp [altExtend_diag_left]
  · rw [altExtend_diag_outer, altExtend_diag_left, altExtend_swap_left l i m k]; simp
  · rw [altExtend_diag_outer, altExtend_diag_outer, altExtend_swap_left l i m j,
      altExtend_swap_right l i j m]; simp
  · simp [altExtend_diag_left, altExtend_diag_right]
  · simp [altExtend_diag_right]
  · rw [altExtend_diag_right, altExtend_diag_outer, altExtend_swap_right l m j i]; simp

/-- A homomorphism carries `altExtend l` to an alternating function `V` when it does so on
distinct triples. Everything is relative to a set `p` of indices. -/
lemma map_altExtend {A : Type} [AddCommGroup A] (e : E →+ A) (l : I → I → I → E)
    (V : I → I → I → A) (p : I → Prop)
    (he : ∀ a b c, p a → p b → p c → a ≠ b → b ≠ c → a ≠ c → e (l a b c) = V a b c)
    (hV : ∀ a b c, p a → p b → p c →
      V a a c = 0 ∧ V a c c = 0 ∧ V a c a = 0 ∧ V b a c = -V a b c ∧ V a c b = -V a b c)
    {i j k : I} (hi : p i) (hj : p j) (hk : p k) : e (altExtend l i j k) = V i j k := by
  unfold altExtend
  split_ifs with h1 h2 h3 h4 h5 h6 h7 h8
  · exact he _ _ _ hi hj hk h1.ne h2.ne (h1.trans h2).ne
  · rw [he _ _ _ hk hi hj h3.ne h1.ne (h3.trans h1).ne, (hV i k j hi hk hj).2.2.2.1,
      (hV i j k hi hj hk).2.2.2.2, neg_neg]
  · rw [map_neg, he _ _ _ hi hk hj h4.1.ne h4.2.ne h1.ne, (hV i j k hi hj hk).2.2.2.2, neg_neg]
  · rcases lt_trichotomy i k with h | rfl | h
    · rcases lt_trichotomy j k with h' | rfl | h'
      · exact absurd h' h2
      · rw [map_zero, (hV i i j hi hi hj).2.1]
      · exact absurd ⟨h, h'⟩ h4
    · rw [map_zero, (hV i i j hi hi hj).2.2.1]
    · exact absurd h h3
  · rw [map_neg, he _ _ _ hj hi hk h5.ne h6.ne (h5.trans h6).ne, (hV i j k hi hj hk).2.2.2.1,
      neg_neg]
  · rw [map_neg, he _ _ _ hk hj hi h7.ne h5.ne (h7.trans h5).ne, (hV j k i hj hk hi).2.2.2.1,
      (hV j i k hj hi hk).2.2.2.2, (hV i j k hi hj hk).2.2.2.1]
    simp
  · rw [he _ _ _ hj hk hi h8.1.ne h8.2.ne h5.ne, (hV j i k hj hi hk).2.2.2.2,
      (hV i j k hi hj hk).2.2.2.1, neg_neg]
  · rcases lt_trichotomy i k with h | rfl | h
    · exact absurd h h6
    · rw [map_zero, (hV i i j hi hi hj).2.2.1]
    · rcases lt_trichotomy j k with h' | rfl | h'
      · exact absurd ⟨h', h⟩ h8
      · rw [map_zero, (hV i i j hi hi hj).2.1]
      · exact absurd h' h7
  · obtain rfl : i = j := le_antisymm (not_lt.mp h5) (not_lt.mp h1)
    rw [map_zero, (hV i i k hi hi hk).1]

end Alternating

section Averaging

variable {X I E : Type} [TopologicalSpace X] [LinearOrder I] {U : I → Opens X}
  [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul ℝ E]

omit [Module ℝ E] [ContinuousSMul ℝ E] in
lemma continuousOn_altExtend {l : I → I → I → X → E}
    (hl : ∀ i j k, ContinuousOn (l i j k) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k}) (i j k : I) :
    ContinuousOn (fun x => altExtend (fun a b c => l a b c x) i j k)
      {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} := by
  have h : ∀ a b c, (∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → x ∈ U a ∧ x ∈ U b ∧ x ∈ U c) →
      ContinuousOn (l a b c) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} :=
    fun a b c hs => (hl a b c).mono hs
  unfold altExtend
  split_ifs
  · exact hl i j k
  · exact h _ _ _ fun x hx => ⟨hx.2.2, hx.1, hx.2.1⟩
  · exact (h _ _ _ fun x hx => ⟨hx.1, hx.2.2, hx.2.1⟩).neg
  · exact continuousOn_const
  · exact (h _ _ _ fun x hx => ⟨hx.2.1, hx.1, hx.2.2⟩).neg
  · exact (h _ _ _ fun x hx => ⟨hx.2.2, hx.2.1, hx.1⟩).neg
  · exact h _ _ _ fun x hx => ⟨hx.2.1, hx.2.2, hx.1⟩
  · exact continuousOn_const
  · exact continuousOn_const

/-- The average `∑ ρₘ L_mij` of an alternating 2-cochain. -/
noncomputable def average (ρ : PartitionOfUnity I X) (l : I → I → I → X → E) (i j : I) (x : X) :
    E := ∑ᶠ m, ρ m x • altExtend (fun a b c => l a b c x) m i j

lemma continuousOn_average (ρ : PartitionOfUnity I X) (hρ : ρ.IsSubordinate fun i => (U i : Set X))
    {l : I → I → I → X → E}
    (hl : ∀ i j k, ContinuousOn (l i j k) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k}) (i j : I) :
    ContinuousOn (average ρ l i j) {x | x ∈ U i ∧ x ∈ U j} := by
  rw [continuousOn_iff_continuous_restrict]
  refine continuous_finsum (fun m => ?_) ?_
  · refine continuous_iff_continuousAt.mpr fun x => ?_
    by_cases hx : (x : X) ∈ tsupport (ρ m)
    · have ho : IsOpen {x | x ∈ U m ∧ x ∈ U i ∧ x ∈ U j} :=
        (U m).isOpen.inter ((U i).isOpen.inter (U j).isOpen)
      have h1 := (continuousOn_altExtend hl m i j).continuousAt
        (ho.mem_nhds ⟨hρ m hx, x.2.1, x.2.2⟩)
      exact ((ρ m).continuous.continuousAt.smul h1).comp continuousAt_subtype_val
    · have h0 : ∀ᶠ y in nhds (x : X), ρ m y = 0 := by
        filter_upwards [(isClosed_tsupport (ρ m)).isOpen_compl.mem_nhds hx] with y hy
        exact image_eq_zero_of_notMem_tsupport hy
      have h1 := continuousAt_subtype_val.eventually h0
      refine (continuousAt_const (y := (0 : E))).congr ?_
      filter_upwards [h1] with y hy
      rw [hy, zero_smul]
  · refine (ρ.locallyFinite.preimage_continuous continuous_subtype_val).subset fun m x hx => ?_
    simp only [Set.mem_preimage, Function.mem_support] at hx ⊢
    exact fun h => hx (by rw [h, zero_smul])

omit [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **`Ȟ² = 0` for the averaged cochain.** If no four distinct members of the cover meet, the
average is a primitive of the alternating cochain. -/
lemma cob_average (ρ : PartitionOfUnity I X) (hρ : ρ.IsSubordinate fun i => (U i : Set X))
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    (l : I → I → I → X → E) {i j k : I} {x : X} (hi : x ∈ U i) (hj : x ∈ U j) (hk : x ∈ U k) :
    cob (fun a b => average ρ l a b x) i j k = altExtend (fun a b c => l a b c x) i j k := by
  have hfin : (Function.support fun m => ρ m x).Finite := ρ.locallyFinite.point_finite x
  have hsum : ∀ g : I → E, ∑ᶠ m, ρ m x • g m = ∑ m ∈ hfin.toFinset, ρ m x • g m := fun g =>
    finsum_eq_sum_of_support_subset _ fun m hm => by
      simp only [Set.Finite.coe_toFinset, Function.mem_support] at hm ⊢
      exact fun h => hm (by rw [h, zero_smul])
  have hone : ∑ m ∈ hfin.toFinset, ρ m x = 1 := by
    rw [← ρ.sum_eq_one (Set.mem_univ x)]
    exact (finsum_eq_sum_of_support_subset _ (by simp)).symm
  simp only [cob, average, hsum]
  rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  calc _ = ∑ m ∈ hfin.toFinset, ρ m x • altExtend (fun a b c => l a b c x) i j k := by
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm' : ρ m x ≠ 0 := by simpa using hm
        have hmU : x ∈ U m := hρ m (subset_tsupport _ hm')
        rw [← smul_add, ← smul_sub, altExtend_cocycle _ (h4 m i j k x hmU hi hj hk)]
    _ = _ := by rw [← Finset.sum_smul, hone, one_smul]

end Averaging

section Main

variable {X I : Type} [TopologicalSpace X] {U : I → Opens X}
  {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]

/-- `V` gives the values of the 2-cocycle `c` at the points of the triple intersections. -/
def IsValue (c : CechGerbe.TwoCocycle U (contPresheaf X G)) (V : I → I → I → X → Additive G) :
    Prop :=
  ∀ (i j k : I) {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k) (x : T),
    V i j k x = Additive.ofMul (sec (c.ev i j k a b d) x)

lemma exists_isValue (c : CechGerbe.TwoCocycle U (contPresheaf X G)) : ∃ V, IsValue c V := by
  have h : ∀ (i j k : I) (x : X), ∃ z : Additive G, ∀ {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j)
      (d : T ⟶ U k) (h : x ∈ T), z = Additive.ofMul (sec (c.ev i j k a b d) ⟨x, h⟩) := by
    intro i j k x
    by_cases hx : x ∈ U i ⊓ U j ⊓ U k
    · refine ⟨Additive.ofMul (sec (c.ev i j k (homOfLE (inf_le_left.trans inf_le_left))
        (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right)) ⟨x, hx⟩),
        fun {T} a b d h => ?_⟩
      have hT : T ≤ U i ⊓ U j ⊓ U k := le_inf (le_inf (leOfHom a) (leOfHom b)) (leOfHom d)
      exact congrArg (fun f => Additive.ofMul (sec f ⟨x, h⟩))
        (c.ev_precomp i j k (homOfLE hT) (homOfLE (inf_le_left.trans inf_le_left))
          (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right))
    · exact ⟨0, fun a b d h => absurd ⟨⟨leOfHom a h, leOfHom b h⟩, leOfHom d h⟩ hx⟩
  choose V hV using h
  exact ⟨V, fun i j k _ a b d x => hV i j k x a b d x.2⟩

variable {c : CechGerbe.TwoCocycle U (contPresheaf X G)} {V : I → I → I → X → Additive G}

lemma IsValue.continuousOn (hV : IsValue c V) (i j k : I) :
    ContinuousOn (V i j k) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} := by
  have hs : {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} = ((U i ⊓ U j ⊓ U k : Opens X) : Set X) := by
    ext x; simp [and_assoc]
  rw [hs, continuousOn_iff_continuous_restrict]
  let a : U i ⊓ U j ⊓ U k ⟶ U i := homOfLE (inf_le_left.trans inf_le_left)
  let b : U i ⊓ U j ⊓ U k ⟶ U j := homOfLE (inf_le_left.trans inf_le_right)
  let d : U i ⊓ U j ⊓ U k ⟶ U k := homOfLE inf_le_right
  refine (continuous_ofMul.comp (sec (c.ev i j k a b d)).continuous).congr fun x => ?_
  exact (hV i j k a b d x).symm

lemma IsValue.isCocycle [LinearOrder I] (hV : IsValue c V) (x : X) :
    IsCocycle (fun s => ∀ i ∈ s, x ∈ U i) fun i j k => V i j k x := by
  intro i j k l hQ
  have hx : x ∈ U i ⊓ U j ⊓ (U k ⊓ U l) :=
    ⟨⟨hQ i (by simp), hQ j (by simp)⟩, hQ k (by simp), hQ l (by simp)⟩
  let a : U i ⊓ U j ⊓ (U k ⊓ U l) ⟶ U i := homOfLE (inf_le_left.trans inf_le_left)
  let b : U i ⊓ U j ⊓ (U k ⊓ U l) ⟶ U j := homOfLE (inf_le_left.trans inf_le_right)
  let d : U i ⊓ U j ⊓ (U k ⊓ U l) ⟶ U k := homOfLE (inf_le_right.trans inf_le_left)
  let f : U i ⊓ U j ⊓ (U k ⊓ U l) ⟶ U l := homOfLE (inf_le_right.trans inf_le_right)
  have h := congrArg (fun g => Additive.ofMul (sec g ⟨x, hx⟩)) (c.cocycle i j k l a b d f)
  have e1 := hV i j k a b d ⟨x, hx⟩
  have e2 := hV i k l a d f ⟨x, hx⟩
  have e3 := hV j k l b d f ⟨x, hx⟩
  have e4 := hV i j l a b f ⟨x, hx⟩
  dsimp only at e1 e2 e3 e4 ⊢
  rw [e1, e2, e3, e4]
  exact h

/-- **`Ȟ²(U, C(-, G)) = 0` on a cover of dimension two.** -/
-- Ref: [leitner2026] lifting-and-descent/yekutieli-lifting
theorem class_eq_one [LinearOrder I] [NormalSpace X] [ParacompactSpace X] (hU : ∀ x, ∃ i, x ∈ U i)
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
    [ContinuousSMul ℝ E] (e : E →+ Additive G) (he : Continuous e)
    (hlog : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∀ f : X → Additive G,
      ContinuousOn f {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} →
      ∃ L : X → E, ContinuousOn L {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} ∧
        ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → e (L x) = f x)
    (c : CechGerbe.TwoCocycle U (contPresheaf X G)) : c.class = 1 := by
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ (fun i => (U i : Set X))
    (fun i => (U i).isOpen) fun x _ => Set.mem_iUnion.mpr (hU x)
  obtain ⟨V, hV⟩ := exists_isValue c
  let W : I → I → X → Additive G := fun i j x =>
    w1 (fun a b d => V a b d x) i j + w2 (fun a b d => V a b d x) i j
  have hVc : ∀ i j k, ContinuousOn (V i j k) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} :=
    hV.continuousOn
  have hVs : ∀ (s : Set X) i j k, (∀ x ∈ s, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k) →
      ContinuousOn (V i j k) s := fun s i j k hs => (hVc i j k).mono hs
  have hWc : ∀ i j, ContinuousOn (W i j) {x | x ∈ U i ∧ x ∈ U j} := by
    intro i j
    refine (hVs _ i i j fun x hx => ⟨hx.1, hx.1, hx.2⟩).add ?_
    unfold w2
    split_ifs
    · exact continuousOn_const
    · unfold V1 cob w1
      exact (hVs _ j i j fun x hx => ⟨hx.2, hx.1, hx.2⟩).sub
        (((hVs _ j j i fun x hx => ⟨hx.2, hx.2, hx.1⟩).add
          (hVs _ i i j fun x hx => ⟨hx.1, hx.1, hx.2⟩)).sub
          (hVs _ j j j fun x hx => ⟨hx.2, hx.2, hx.2⟩))
  let N : I → I → I → X → Additive G := fun i j k x => V2 (fun a b d => V a b d x) i j k
  have hN : ∀ i j k x, N i j k x = V i j k x - cob (fun a b => W a b x) i j k := fun i j k x =>
    V2_eq_sub_cob i j k
  have hNc : ∀ i j k, ContinuousOn (N i j k) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} := by
    intro i j k
    refine ContinuousOn.congr ?_ fun x _ => hN i j k x
    exact (hVc i j k).sub ((((hWc i j).mono fun x hx => ⟨hx.1, hx.2.1⟩).add
      ((hWc j k).mono fun x hx => ⟨hx.2.1, hx.2.2⟩)).sub
      ((hWc i k).mono fun x hx => ⟨hx.1, hx.2.2⟩))
  have hl : ∀ i j k, ∃ L : X → E, ContinuousOn L {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} ∧
      (i ≠ j → j ≠ k → i ≠ k → ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → e (L x) = N i j k x) := by
    intro i j k
    by_cases h : i ≠ j ∧ j ≠ k ∧ i ≠ k
    · obtain ⟨L, h1, h2⟩ := hlog i j k h.1 h.2.1 h.2.2 (N i j k) (hNc i j k)
      exact ⟨L, h1, fun _ _ _ => h2⟩
    · exact ⟨0, continuousOn_const, fun h1 h2 h3 => absurd ⟨h1, h2, h3⟩ h⟩
  choose l hlc hle using hl
  let g : I → I → X → Additive G := fun i j x => e (average ρ l i j x) + W i j x
  have hgc : ∀ i j, ContinuousOn (g i j) {x | x ∈ U i ∧ x ∈ U j} := fun i j =>
    (he.comp_continuousOn (continuousOn_average ρ hρ hlc i j)).add (hWc i j)
  have key : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k →
      V i j k x = g i j x + g j k x - g i k x := by
    intro i j k x hi hj hk
    have h1 := cob_average ρ hρ h4 l hi hj hk
    have hQ : Simplicial fun s : Finset I => ∀ i ∈ s, x ∈ U i :=
      ⟨fun hts hs i hi => hs i (hts hi)⟩
    have h2 : e (altExtend (fun a b d => l a b d x) i j k) = N i j k x := by
      refine map_altExtend e _ (fun a b d => N a b d x) (fun a => x ∈ U a)
        (fun a b d ha hb hd h h' h'' => hle a b d h h' h'' x ⟨ha, hb, hd⟩)
        (fun a b d ha hb hd => ?_) hi hj hk
      refine V2_alt hQ (hV.isCocycle x) (x := a) (y := b) (z := d) ?_
        (by simp) (by simp) (by simp)
      intro t ht
      simp only [Finset.mem_insert, Finset.mem_singleton] at ht
      rcases ht with rfl | rfl | rfl <;> assumption
    rw [← h1, hN] at h2
    simp only [cob, map_add, map_sub] at h2
    simp only [g]
    linear_combination (norm := abel) -h2
  rw [CechGerbe.TwoCocycle.class_eq_one_iff fun T x y => contPresheaf_comm T x y]
  refine ⟨{ ev := fun i j T a b => (⟨fun x => Additive.toMul (g i j x), ?_⟩ : C(T, G))
            ev_precomp := fun i j T T' φ a b => rfl }, fun i j k T a b d => ?_⟩
  · exact continuous_toMul.comp ((hgc i j).comp_continuous continuous_subtype_val fun x =>
      ⟨leOfHom a x.2, leOfHom b x.2⟩)
  · refine ContinuousMap.ext fun x => ?_
    have h := key i j k x (leOfHom a x.2) (leOfHom b x.2) (leOfHom d x.2)
    rw [show V i j k x = _ from hV i j k a b d x, sub_eq_add_neg] at h
    exact congrArg Additive.toMul h

end Main


end CentralExtension.Cech

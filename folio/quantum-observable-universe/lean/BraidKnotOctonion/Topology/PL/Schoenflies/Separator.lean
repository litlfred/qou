/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Complex
import BraidKnotOctonion.Topology.PL.Schoenflies.LatticeShift
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation
import Mathlib.Analysis.Convex.StdSimplex

set_option autoImplicit false

/-!
# Functions on a complex extend to space

`p : V → ℝ³` are the positions of the vertices and `s i` the vertex sets of the simplices of a finite complex:
two of them meet only in their common face (`MeetsProperly`).

* `exists_separator`: two such simplices are separated by an affine function that vanishes on the common face,
  is negative at the other vertices of the first one and positive at those of the second one.
* `exists_affine_extension`: **a function given at the vertices, extended affinely over the simplices, is the
  restriction of a minimum of maxima of affine functions on space.**

For the extension, let `f i` be an affine function with the given values on `s i`, and `ℓ i j` separate `s i`
from `s j`. For large `N` the function `minᵢ maxⱼ (f i + max 0 (N ℓ i j))` is `f i` on `s i`: on `s j` the
number `f i + N ℓ i j` is at least `f j`, since this holds at each vertex.
-/

namespace QOU.MathlibExt.PL

open Finset

variable {V : Type} [Fintype V] [DecidableEq V] {p : V → Fin 3 → ℝ}

/-- **Two simplices that meet in a common face have a separating affine function** that vanishes on that
face only. -/
theorem exists_separator {A B : Finset V} (h : MeetsProperly p A B) :
    ∃ ℓ : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, (∀ v ∈ A, v ∈ B → ℓ (p v) = 0) ∧ (∀ v ∈ A, v ∉ B → ℓ (p v) < 0) ∧
      ∀ v ∈ B, v ∉ A → 0 < ℓ (p v) := by
  let q : V → (Fin 3 → ℝ) × ℝ := fun v => (p v, 1)
  let ε : V → ℝ := fun v => if v ∈ A then (if v ∈ B then 0 else -1) else if v ∈ B then 1 else 0
  let L : (V → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) × ℝ := ∑ v, (ε v • LinearMap.proj v).smulRight (q v)
  let M : (V → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) × ℝ :=
    ∑ v, ((if v ∈ A ∧ v ∈ B then (1 : ℝ) else 0) • LinearMap.proj v).smulRight (q v)
  have hL : ∀ c, L c = ∑ v, (ε v * c v) • q v := fun c => by simp [L]
  have hM : ∀ c, M c = ∑ v, ((if v ∈ A ∧ v ∈ B then (1 : ℝ) else 0) * c v) • q v := fun c => by
    simp only [M, LinearMap.sum_apply, LinearMap.smulRight_apply, LinearMap.smul_apply,
      LinearMap.proj_apply, smul_eq_mul]
  let K : Set (V → ℝ) := stdSimplex ℝ V ∩ {c | ∀ v, ε v = 0 → c v = 0}
  have hKc := (isCompact_stdSimplex V).inter_right (t := {c | ∀ v, ε v = 0 → c v = 0}) (by
    rw [Set.setOf_forall]
    refine isClosed_iInter fun v => ?_
    by_cases hv : ε v = 0
    · simpa [hv] using isClosed_eq (continuous_apply v) continuous_const
    · simp [hv])
  have hKx : Convex ℝ K := (convex_stdSimplex ℝ V).inter fun c hc d hd r s _ _ _ v hv => by
    simp [hc v hv, hd v hv]
  have hdis : Disjoint (L '' K) (LinearMap.range M : Set ((Fin 3 → ℝ) × ℝ)) := by
    rw [Set.disjoint_left]
    rintro _ ⟨c, ⟨⟨hc0, hc1⟩, hcε⟩, rfl⟩ ⟨γ, hγ⟩
    rw [hL, hM, ← sub_eq_zero, ← sum_sub_distrib] at hγ
    -- the two sides as weights on `A` and on `B`
    let a : V → ℝ := fun v => if v ∈ A then (if v ∈ B then max (γ v) 0 else c v) else 0
    let b : V → ℝ := fun v => if v ∈ B then (if v ∈ A then max (-γ v) 0 else c v) else 0
    have hab : ∀ v, a v - b v = (if v ∈ A ∧ v ∈ B then (1 : ℝ) else 0) * γ v - ε v * c v := fun v => by
      by_cases h1 : v ∈ A <;> by_cases h2 : v ∈ B <;> simp only [a, b, ε, h1, h2] <;> simp
    have ha0 : ∀ v, 0 ≤ a v := fun v => by
      simp only [a]; split_ifs
      exacts [le_max_right _ _, hc0 v, le_rfl]
    have hb0 : ∀ v, 0 ≤ b v := fun v => by
      simp only [b]; split_ifs
      exacts [le_max_right _ _, hc0 v, le_rfl]
    have hsum : ∑ v, (a v - b v) • q v = 0 := by
      rw [← hγ]; exact sum_congr rfl fun v _ => by rw [hab, sub_smul]
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 hsum
    simp only [Prod.fst_sum, Prod.snd_sum, Prod.smul_fst, Prod.smul_snd, q, smul_eq_mul, mul_one,
      Prod.fst_zero, Prod.snd_zero] at h1 h2
    have h1 : ∑ v, a v • p v = ∑ v, b v • p v := by
      rw [← sub_eq_zero, ← sum_sub_distrib, ← h1]; exact sum_congr rfl fun v _ => (sub_smul _ _ _).symm
    have h2 : ∑ v, a v = ∑ v, b v := by rw [← sub_eq_zero, ← sum_sub_distrib, h2]
    -- the total is positive
    have hN : 0 < ∑ v, a v := by
      refine lt_of_le_of_ne (sum_nonneg fun v _ => ha0 v) fun h0 => ?_
      have ea := (sum_eq_zero_iff_of_nonneg fun v _ => ha0 v).1 h0.symm
      have eb := (sum_eq_zero_iff_of_nonneg fun v _ => hb0 v).1 (h2 ▸ h0.symm)
      have : ∀ v, c v = 0 := fun v => by
        by_cases hv : ε v = 0
        · exact hcε v hv
        · have := hab v
          rw [ea v (mem_univ _), eb v (mem_univ _), sub_zero] at this
          have h3 : ¬(v ∈ A ∧ v ∈ B) := fun h => hv (by simp [ε, h.1, h.2])
          rw [if_neg h3, zero_mul, zero_sub, zero_eq_neg] at this
          exact (mul_eq_zero.1 this).resolve_left hv
      rw [sum_eq_zero fun v _ => this v] at hc1
      exact zero_ne_one hc1
    set N := ∑ v, a v
    have heq := h (fun v => a v / N) (fun v => b v / N)
      ⟨fun v => div_nonneg (ha0 v) hN.le, by rw [← sum_div, div_self hN.ne'], fun v hv => by
        simp [a, hv]⟩
      ⟨fun v => div_nonneg (hb0 v) hN.le, by rw [← sum_div, ← h2, div_self hN.ne'], fun v hv => by
        simp [b, hv]⟩ (by
        unfold realize
        have e : ∀ d : V → ℝ, ∑ v, (d v / N) • p v = N⁻¹ • ∑ v, d v • p v := fun d => by
          rw [smul_sum]; exact sum_congr rfl fun v _ => by rw [smul_smul, div_eq_inv_mul]
        rw [e, e, h1])
    have heq : ∀ v, a v = b v := fun v => by
      have := congrFun heq v
      exact (div_left_inj' hN.ne').1 this
    have : ∀ v, c v = 0 := fun v => by
      by_cases hv : ε v = 0
      · exact hcε v hv
      · have := hab v
        have h3 : ¬(v ∈ A ∧ v ∈ B) := fun h => hv (by simp [ε, h.1, h.2])
        rw [heq v, sub_self, if_neg h3, zero_mul, zero_sub, zero_eq_neg] at this
        exact (mul_eq_zero.1 this).resolve_left hv
    rw [sum_eq_zero fun v _ => this v] at hc1
    exact zero_ne_one hc1
  obtain ⟨g, u, w, hg1, huw, hg2⟩ := geometric_hahn_banach_compact_closed (hKx.linear_image L)
    (hKc.image L.continuous_of_finiteDimensional) (LinearMap.range M).convex
    (LinearMap.range M).closed_of_finiteDimensional hdis
  have hw : w < 0 := by simpa using hg2 0 (Submodule.zero_mem _)
  have hg0 : ∀ y ∈ LinearMap.range M, g y = 0 := fun y hy => by
    by_contra hne
    have := hg2 ((w / g y) • y) (Submodule.smul_mem _ _ hy)
    rw [map_smul, smul_eq_mul, div_mul_cancel₀ _ hne] at this
    exact lt_irrefl _ this
  have key : ∀ v, ε v ≠ 0 → ε v * g (q v) < 0 := fun v hv => by
    have := hg1 (L (Pi.single v 1)) ⟨_, ⟨single_mem_stdSimplex ℝ v, fun u hu => by
      rw [Pi.single_eq_of_ne]; rintro rfl; exact hv hu⟩, rfl⟩
    rw [hL, sum_eq_single v (fun u _ hu => by simp [hu]) (by simp)] at this
    simp only [Pi.single_eq_same, mul_one, map_smul, smul_eq_mul] at this
    linarith
  refine ⟨-((g : (Fin 3 → ℝ) × ℝ →ₗ[ℝ] ℝ).toAffineMap.comp
    ((AffineMap.id ℝ _).prod (AffineMap.const ℝ _ 1))), fun v h1 h2 => ?_, fun v h1 h2 => ?_, fun v h1 h2 => ?_⟩
  · have := hg0 (q v) ⟨Pi.single v 1, by
      rw [hM, sum_eq_single v (fun u _ hu => by simp [hu]) (by simp)]; simp [h1, h2]⟩
    change -g (q v) = 0
    rw [this, neg_zero]
  · have := key v (by simp [ε, h1, h2])
    simp only [ε, h1, h2, if_true, if_false] at this
    change -g (q v) < 0; linarith
  · have := key v (by simp [ε, h1, h2])
    simp only [ε, h1, h2, if_true, if_false] at this
    change 0 < -g (q v); linarith

omit [Fintype V] in
/-- An affine function on a point given by weights. -/
lemma affine_realize [Fintype V] (ℓ : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) {A : Finset V} {w : V → ℝ} (hw : IsBaryOn A w) :
    ℓ (realize p w) = ∑ v, w v * ℓ (p v) := by
  have e : ∀ x, ℓ x = ℓ.linear x + ℓ 0 := affine_apply_eq ℝ ℓ
  rw [e, realize, map_sum]
  simp only [e (p _), map_smul, smul_eq_mul, mul_add, sum_add_distrib, ← sum_mul, hw.2.1, one_mul]

variable {κ : Type} [Fintype κ] [Nonempty κ] {s : κ → Finset V}

/-- **The affine extension over the simplices of a function on the vertices is the restriction of a
minimum of maxima of affine functions.** -/
theorem exists_affine_extension (h : ∀ i j, MeetsProperly p (s i) (s j)) (f : V → ℝ) :
    ∃ b : κ → Option κ → (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, ∀ k w, IsBaryOn (s k) w →
      lattice b (realize p w) = ∑ v, w v * f v := by
  -- an affine function on each simplex
  have hf : ∀ i, ∃ g : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, ∀ v ∈ s i, g (p v) = f v := fun i => by
    have hv : ∀ v, ∃ ℓ : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, v ∈ s i → (∀ u ∈ s i, u ≠ v → ℓ (p u) = 0) ∧ 0 < ℓ (p v) :=
      fun v => by
        by_cases hv : v ∈ s i
        · obtain ⟨ℓ, h1, -, h3⟩ := exists_separator (p := p) (A := (s i).erase v) (B := s i)
            fun t t' ht ht' e => h i i t t' ⟨ht.1, ht.2.1, fun u hu => ht.2.2 u fun h => hu (mem_of_mem_erase h)⟩ ht' e
          exact ⟨ℓ, fun _ => ⟨fun u hu huv => h1 u (mem_erase.2 ⟨huv, hu⟩) hu, h3 v hv (notMem_erase _ _)⟩⟩
        · exact ⟨0, fun h => absurd h hv⟩
    choose ℓ hℓ using hv
    refine ⟨∑ v ∈ s i, (f v / ℓ v (p v)) • ℓ v, fun v hv => ?_⟩
    have e : ∀ (t : Finset V) (g : V → (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) x, (∑ v ∈ t, g v) x = ∑ v ∈ t, g v x := by
      intro t g x
      induction t using Finset.induction_on with
      | empty => simp
      | insert a t ha ih => rw [sum_insert ha, sum_insert ha, AffineMap.coe_add, Pi.add_apply, ih]
    rw [e, sum_eq_single v (fun u hu huv => ?_) fun h => absurd hv h]
    · simp only [AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
      exact div_mul_cancel₀ _ (hℓ v hv).2.ne'
    · simp only [AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul]
      rw [(hℓ u hu).1 v hv huv.symm, mul_zero]
  choose g hg using hf
  choose ℓ h0 h1 h2 using fun i j => exists_separator (h i j)
  -- the slope
  let r : κ × κ × V → ℝ := fun x => |f x.2.2 - g x.1 (p x.2.2)| / |ℓ x.1 x.2.1 (p x.2.2)|
  set N := ∑ x, r x with hN
  have hr : ∀ x, 0 ≤ r x := fun x => div_nonneg (abs_nonneg _) (abs_nonneg _)
  have hN0 : 0 ≤ N := sum_nonneg fun x _ => hr x
  have hNr : ∀ i k v, v ∈ s k → v ∉ s i → f v ≤ g i (p v) + N * ℓ i k (p v) := fun i k v hv hv' => by
    have hp := h2 i k v hv hv'
    have := single_le_sum (fun x _ => hr x) (mem_univ (i, k, v))
    have h3 : |f v - g i (p v)| / |ℓ i k (p v)| ≤ N := this
    rw [abs_of_pos hp, div_le_iff₀ hp] at h3
    linarith [le_abs_self (f v - g i (p v))]
  refine ⟨fun i j => j.elim (g i) fun j => g i + N • ℓ i j, fun k w hw => ?_⟩
  have hw0 : ∀ v, v ∉ s k → w v = 0 := hw.2.2
  refine (lattice_eq_iff _ _ _).2 ⟨fun i => ⟨some k, ?_⟩, k, fun j => ?_⟩
  · change _ ≤ (g i + N • ℓ i k) (realize p w)
    rw [affine_realize _ hw]
    refine sum_le_sum fun v _ => ?_
    by_cases hv : v ∈ s k
    · refine mul_le_mul_of_nonneg_left ?_ (hw.1 v)
      change f v ≤ g i (p v) + N * ℓ i k (p v)
      by_cases hv' : v ∈ s i
      · rw [hg i v hv', h0 i k v hv' hv, mul_zero, add_zero]
      · exact hNr i k v hv hv'
    · rw [hw0 v hv, zero_mul, zero_mul]
  · have hle : ∀ v ∈ s k, (j.elim (g k) fun j => g k + N • ℓ k j) (p v) ≤ f v := fun v hv => by
      cases j with
      | none => exact (hg k v hv).le
      | some j =>
        change g k (p v) + N * ℓ k j (p v) ≤ f v
        rw [hg k v hv]
        have : ℓ k j (p v) ≤ 0 := by
          by_cases hv' : v ∈ s j
          · exact (h0 k j v hv hv').le
          · exact (h1 k j v hv hv').le
        linarith [mul_nonpos_of_nonneg_of_nonpos hN0 this]
    rw [affine_realize _ hw]
    refine sum_le_sum fun v _ => ?_
    by_cases hv : v ∈ s k
    · exact mul_le_mul_of_nonneg_left (hle v hv) (hw.1 v)
    · rw [hw0 v hv, zero_mul, zero_mul]

/-- **Small moves of the vertices along a line direction come from piecewise-linear homeomorphisms of
space.** The vertex `v` moves by `(t * f v) • u`, for all small `t ≥ 0`, and each point of space moves in the
direction `u`. -/
theorem exists_move (h : ∀ i j, MeetsProperly p (s i) (s j)) (f : V → ℝ) (u : Fin 3 → ℝ) :
    ∃ δ > 0, ∀ t : ℝ, 0 ≤ t → t < δ → ∃ H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsPLHomeo ℝ H ∧
      (∀ x, ∃ r : ℝ, H x = x + r • u) ∧ ∀ k w, IsBaryOn (s k) w →
        H (realize p w) = realize (fun v => p v + (t * f v) • u) w := by
  obtain ⟨b, hb⟩ := exists_affine_extension h f
  set m := ∑ x : κ × Option κ, |(b x.1 x.2).linear u| with hm
  have hm0 : 0 ≤ m := sum_nonneg fun _ _ => abs_nonneg _
  refine ⟨(m + 1)⁻¹, by positivity, fun t ht0 ht => ?_⟩
  have hw : ∀ i j, -1 < ((t • b i j : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ)).linear u := fun i j => by
    have h1 : |(b i j).linear u| ≤ m :=
      single_le_sum (f := fun x : κ × Option κ => |(b x.1 x.2).linear u|) (fun _ _ => abs_nonneg _) (mem_univ (i, j))
    have h2 := neg_abs_le ((b i j).linear u)
    have h3 : t * (m + 1) < 1 := by
      rw [← lt_div_iff₀ (by positivity), one_div]; exact ht
    change -1 < t * (b i j).linear u
    nlinarith
  refine ⟨latticeEquiv hw, isPLHomeo_latticeEquiv hw, fun x => ⟨_, latticeEquiv_apply hw x⟩, fun k w hk => ?_⟩
  have hl : lattice (fun i j => t • b i j) (realize p w) = t * ∑ v, w v * f v := by
    obtain ⟨h1, i, h2⟩ := (lattice_eq_iff b _ _).1 (hb k w hk)
    exact (lattice_eq_iff _ _ _).2 ⟨fun i => (h1 i).imp fun j h => mul_le_mul_of_nonneg_left h ht0,
      i, fun j => mul_le_mul_of_nonneg_left (h2 j) ht0⟩
  rw [latticeEquiv_apply, hl]
  unfold realize
  simp only [smul_add, sum_add_distrib, smul_smul]
  rw [← sum_smul, mul_sum]
  congr 2
  exact sum_congr rfl fun v _ => by ring

end QOU.MathlibExt.PL

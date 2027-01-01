import Mathlib.Data.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.BorromeanComplement.Solve

/-!
# The points of the cube with sides in a given direction

For a direction `d` in the triangle `d i ≥ 0`, `∑ d i = 1` the corners `0` and `1` of the cube are connected by points whose sides are proportional to `d`.
So every level between `0` and `3` occurs. For `d` a vertex of the triangle the points are on three edges of the cube. For the other `d` the points
with sides `k d` are two arcs, for `0 ≤ k ≤ k₀`: one starts at the corner `0`, the other at the corner `1`, and they have a common end at `k₀`.

Archimedean step: T3 `exists_sideArc`
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open Set

/-- **The corners are connected by points with sides in the direction `d`.** -/
theorem exists_sideArc {d : Fin 3 → ℝ} (hd : ∀ i, 0 ≤ d i) (hs : d 0 + d 1 + d 2 = 1) :
    ∃ C : Set (Fin 3 → ℝ), IsPreconnected C ∧ 0 ∈ C ∧ 1 ∈ C ∧ ∀ p ∈ C, InCube p ∧ ∃ k, 0 ≤ k ∧ ∀ i, side p i = k * d i := by
  by_cases hv : ∃ j, d j = 1
  · -- a vertex of the triangle
    obtain ⟨j, hj⟩ := hv
    have h0 : ∀ i, i ≠ j → d i = 0 := by
      intro i hi
      have a0 := hd 0; have a1 := hd 1; have a2 := hd 2
      fin_cases j <;> fin_cases i <;> first | exact absurd rfl hi | skip
      · show d 1 = 0; have : d 0 = 1 := hj; linarith
      · show d 2 = 0; have : d 0 = 1 := hj; linarith
      · show d 0 = 0; have : d 1 = 1 := hj; linarith
      · show d 2 = 0; have : d 1 = 1 := hj; linarith
      · show d 0 = 0; have : d 2 = 1 := hj; linarith
      · show d 1 = 0; have : d 2 = 1 := hj; linarith
    -- first the coordinate `j + 2` goes from `0` to `1`, then `j + 1`, then `j`
    let a : ℝ → ℝ := fun T => min T 1
    let b : ℝ → ℝ := fun T => min (max (T - 1) 0) 1
    let c : ℝ → ℝ := fun T => max (T - 2) 0
    let P : ℝ → Fin 3 → ℝ := fun T i => if i = j then c T else if i = j + 1 then b T else a T
    have hP : Continuous P := by
      refine continuous_pi fun i => ?_
      have ha : Continuous a := by fun_prop
      have hb : Continuous b := by fun_prop
      have hc : Continuous c := by fun_prop
      by_cases h1 : i = j
      · simpa only [P, if_pos h1] using hc
      · by_cases h2 : i = j + 1
        · simpa only [P, if_neg h1, if_pos h2] using hb
        · simpa only [P, if_neg h1, if_neg h2] using ha
    refine ⟨P '' Icc 0 3, isPreconnected_Icc.image P hP.continuousOn, ⟨0, by norm_num, ?_⟩, ⟨3, by norm_num, ?_⟩, ?_⟩
    · funext i; simp only [P, a, b, c]; split_ifs <;> norm_num
    · funext i; simp only [P, a, b, c]; split_ifs <;> norm_num
    rintro _ ⟨T, hT, rfl⟩
    obtain ⟨ha, hb, hc, hab, hbc⟩ : (0 ≤ a T ∧ a T ≤ 1) ∧ (0 ≤ b T ∧ b T ≤ 1) ∧ (0 ≤ c T ∧ c T ≤ 1) ∧ b T * (1 - a T) = 0 ∧ c T * (1 - b T) = 0 := by
      refine ⟨⟨le_min hT.1 zero_le_one, min_le_right _ _⟩, ⟨le_min (le_max_right _ _) zero_le_one, min_le_right _ _⟩,
        ⟨le_max_right _ _, max_le (by linarith [hT.2]) zero_le_one⟩, ?_, ?_⟩
      · rcases le_total T 1 with h | h
        · simp only [b]; rw [max_eq_right (by linarith), min_eq_left zero_le_one, zero_mul]
        · simp only [a]; rw [min_eq_right h, sub_self, mul_zero]
      · rcases le_total T 2 with h | h
        · simp only [c]; rw [max_eq_right (by linarith), zero_mul]
        · simp only [b]; rw [max_eq_left (by linarith), min_eq_right (by linarith), sub_self, mul_zero]
    show InCube (fun i => if i = j then c T else if i = j + 1 then b T else a T) ∧ ∃ k, 0 ≤ k ∧
      ∀ i, side (fun i => if i = j then c T else if i = j + 1 then b T else a T) i = k * d i
    generalize a T = a at *
    generalize b T = b at *
    generalize c T = c at *
    refine ⟨fun i => ?_, a * (1 - c), mul_nonneg ha.1 (sub_nonneg.2 hc.2), fun i => ?_⟩
    · show 0 ≤ ite _ _ _ ∧ ite _ _ _ ≤ (1 : ℝ)
      split_ifs <;> assumption
    · by_cases hi : i = j
      · subst hi
        rw [hj, mul_one, side]
        fin_cases i <;> simp
      · rw [h0 i hi, mul_zero, side]
        fin_cases j <;> fin_cases i <;> first | exact absurd rfl hi | skip
        all_goals simp
        all_goals first | (rcases mul_eq_zero.1 hab with h | h <;> [left; right] <;> linarith) | (rcases mul_eq_zero.1 hbc with h | h <;> [left; right] <;> linarith)
  · push_neg at hv
    have hlt : ∀ i, d i < 1 := by
      intro i
      refine lt_of_le_of_ne ?_ (hv i)
      have a0 := hd 0; have a1 := hd 1; have a2 := hd 2
      fin_cases i
      · show d 0 ≤ 1; linarith
      · show d 1 ≤ 1; linarith
      · show d 2 ≤ 1; linarith
    set D := d 0 * d 1 * d 2 with hD
    have hD0 : 0 ≤ D := mul_nonneg (mul_nonneg (hd 0) (hd 1)) (hd 2)
    let g : ℝ → ℝ := fun k => (1 - k) ^ 2 - 4 * k ^ 3 * D
    have hg : Continuous g := by fun_prop
    obtain ⟨k₀, ⟨k0, k1⟩, hk⟩ : (0 : ℝ) ∈ g '' Icc 0 1 :=
      intermediate_value_Icc' zero_le_one hg.continuousOn ⟨by simp only [g]; linarith, by simp only [g]; norm_num⟩
    have hanti : ∀ k ∈ Icc (0 : ℝ) k₀, 0 ≤ g k := by
      intro k hk'
      have h1 : k ^ 3 ≤ k₀ ^ 3 := pow_le_pow_left₀ hk'.1 hk'.2 3
      have h2 : (1 - k₀) ^ 2 ≤ (1 - k) ^ 2 := pow_le_pow_left₀ (by linarith) (by linarith [hk'.2]) 2
      have h3 := mul_le_mul_of_nonneg_right h1 hD0
      have h4 : (1 - k₀) ^ 2 - 4 * k₀ ^ 3 * D = 0 := hk
      show 0 ≤ (1 - k) ^ 2 - 4 * k ^ 3 * D
      linarith
    -- the arc with the sign `σ`
    let v : ℝ → ℝ → ℝ := fun σ k => (1 - k + σ * Real.sqrt (g k)) / 2
    let P : ℝ → ℝ → Fin 3 → ℝ := fun σ k i => (k * d (i + 1) + v σ k) * (1 - k * d (i + 2))⁻¹
    have hpos : ∀ k ∈ Icc (0 : ℝ) k₀, ∀ i, 0 < 1 - k * d i := by
      intro k hk' i
      have : k * d i ≤ 1 * d i := mul_le_mul_of_nonneg_right (hk'.2.trans k1) (hd i)
      linarith [hlt i]
    have hP : ∀ σ, ContinuousOn (P σ) (Icc 0 k₀) := by
      intro σ
      have hv : Continuous (v σ) := by
        have := Real.continuous_sqrt.comp hg
        exact ((continuous_const.sub continuous_id).add (continuous_const.mul this)).div_const 2
      refine continuousOn_pi.2 fun i => ContinuousOn.mul ?_ (ContinuousOn.inv₀ ?_ fun k h => (hpos k h _).ne') <;>
        exact Continuous.continuousOn (by fun_prop)
    -- a point on the arc
    have key : ∀ σ : ℝ, (σ = 1 ∨ σ = -1) → ∀ k ∈ Icc (0 : ℝ) k₀, InCube (P σ k) ∧ ∃ k', 0 ≤ k' ∧ ∀ i, side (P σ k) i = k' * d i := by
      intro σ hσ k hk'
      have hr0 := Real.sqrt_nonneg (g k)
      have hr2 : Real.sqrt (g k) ^ 2 = g k := Real.sq_sqrt (hanti k hk')
      have hk1 : 0 ≤ 1 - k := by linarith [hk'.2]
      have hr1 : Real.sqrt (g k) ≤ 1 - k := by
        rw [← Real.sqrt_sq hk1]
        refine Real.sqrt_le_sqrt ?_
        have := mul_nonneg (pow_nonneg hk'.1 3) hD0
        simp only [g]; linarith
      have hσ2 : σ ^ 2 = 1 := by rcases hσ with rfl | rfl <;> norm_num
      have h1 : 0 ≤ v σ k := by simp only [v]; rcases hσ with rfl | rfl <;> linarith
      have h2 : 0 ≤ 1 - k - v σ k := by simp only [v]; rcases hσ with rfl | rfl <;> linarith
      obtain ⟨p, hp, -, -, h3, h4⟩ := exists_of_side (w := fun i => k * d i) (c := fun i => (1 - k * d i)⁻¹) h2 h1
        (fun i => mul_nonneg hk'.1 (hd i)) (fun i => (inv_pos.2 (hpos k hk' i)).le)
        (fun i => inv_mul_cancel₀ (hpos k hk' i).ne') (by linear_combination k * hs) (by
          have : g k = (1 - k) ^ 2 - 4 * k ^ 3 * D := rfl
          rw [this] at hr2
          simp only [v]
          linear_combination (-(1 / 4) * Real.sqrt (g k) ^ 2) * hσ2 - (1 / 4) * hr2 + k ^ 3 * hD)
      obtain rfl : p = P σ k := funext h4
      exact ⟨hp, k, hk'.1, h3⟩
    have hk0 : k₀ ∈ Icc (0 : ℝ) k₀ := ⟨k0, le_rfl⟩
    have h00 : (0 : ℝ) ∈ Icc (0 : ℝ) k₀ := ⟨le_rfl, k0⟩
    have g0 : g 0 = 1 := by simp [g]
    have e3 : P (-1) k₀ = P 1 k₀ := by
      have : g k₀ = 0 := hk
      simp only [P, v, this, Real.sqrt_zero, mul_zero]
    refine ⟨P (-1) '' Icc 0 k₀ ∪ P 1 '' Icc 0 k₀, IsPreconnected.union (P 1 k₀) ⟨k₀, hk0, e3⟩ ⟨k₀, hk0, rfl⟩
      (isPreconnected_Icc.image _ (hP _)) (isPreconnected_Icc.image _ (hP _)), .inl ⟨0, h00, ?_⟩, .inr ⟨0, h00, ?_⟩, ?_⟩
    · funext i; simp [P, v, g0]
    · funext i; simp [P, v, g0]
    · rintro _ (⟨k, hk', rfl⟩ | ⟨k, hk', rfl⟩)
      · exact key (-1) (.inr rfl) k hk'
      · exact key 1 (.inl rfl) k hk'

end QOU.Core.BorromeanComplement

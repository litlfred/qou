/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreCoefficients.TendstoGc

set_option autoImplicit false

/-!
# The coefficients of `(1 - x) ^ (-1/2)`: `tendsto_gc_shift`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- the shifted normalised coefficient has the same limit -/
theorem tendsto_gc_shift (k : ℕ) : Tendsto (fun m : ℕ => √(2 * m + 1) * gc (m - k)) atTop (𝓝 √(2 / Real.pi)) := by
  induction k with
  | zero => simpa using tendsto_gc_sqrt
  | succ k ih =>
    have r : Tendsto (fun m : ℕ => (2 * ((m - k : ℕ) : ℝ)) / (2 * ((m - k : ℕ) : ℝ) - 1)) atTop (𝓝 1) := by
      have t : Tendsto (fun x : ℝ => (2 * x) / (2 * x - 1)) atTop (𝓝 1) := by
        have : Tendsto (fun x : ℝ => 1 + 1 / (2 * x - 1)) atTop (𝓝 (1 + 0)) :=
          tendsto_const_nhds.add (tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right _ _
            (tendsto_id.const_mul_atTop two_pos)))
        rw [add_zero] at this
        refine this.congr' ?_
        filter_upwards [eventually_gt_atTop 1] with x hx
        have : 2 * x - 1 ≠ 0 := by linarith
        field_simp; ring
      exact (t.comp tendsto_natCast_atTop_atTop).comp (tendsto_sub_atTop_nat k)
    have := ih.mul r
    rw [mul_one] at this
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop (k + 1)] with m hm
    obtain ⟨j, hj⟩ : ∃ j, m - k = j + 1 := ⟨m - k - 1, by omega⟩
    have hj2 : m - (k + 1) = j := by omega
    have s : gc (j + 1) = gc j * ((2 * (j : ℝ) + 1) / (2 * j + 2)) := by
      have := gc_rec (R := ℝ) j
      field_simp; linarith
    rw [hj2, hj, s]
    push_cast
    have : (2 : ℝ) * (j + 1) - 1 ≠ 0 := by have := Nat.cast_nonneg (α := ℝ) j; linarith
    have : (2 : ℝ) * j + 1 ≠ 0 := by positivity
    have e : (2 : ℝ) * (j + 1) - 1 = 2 * j + 1 := by ring
    rw [e]; field_simp

end

end MathlibExt.LegendreSum

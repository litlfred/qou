import QOU.Nuclear.T3BondCountStrandReuse
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Archimedean `Filter.Tendsto` wrapper for `T3BondCountStrandReuse`

Specialises `T3BondCountStrandReuse.t3Count_perNucleon_abs_sub_le` to `ℝ` and `Filter.Tendsto`.
-/

namespace QOU.Nuclear.T3BondCountStrandReuse

/-- The per-nucleon T3 count tends to `3/2`. -/
theorem t3Count_perNucleon_tendsto :
    Filter.Tendsto (fun A : ℕ => ((t3Count A : ℝ) / A)) Filter.atTop (nhds (3 / 2)) := by
  have h0 : Filter.Tendsto (fun A : ℕ => (3 / 2 : ℝ) * (1 / (A : ℝ))) Filter.atTop (nhds 0) := by
    simpa using (tendsto_one_div_atTop_nhds_zero_nat).const_mul (3 / 2 : ℝ)
  rw [tendsto_iff_dist_tendsto_zero]
  refine squeeze_zero' (Filter.Eventually.of_forall fun _ => dist_nonneg) ?_ h0
  filter_upwards [Filter.eventually_gt_atTop 0] with A hA
  have h := t3Count_perNucleon_abs_sub_le (K := ℝ) A hA (by norm_num)
    (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hA.ne'))
  simp only [Ring.inverse_eq_inv'] at h
  rw [Real.dist_eq]
  convert h using 2 <;> ring

end QOU.Nuclear.T3BondCountStrandReuse

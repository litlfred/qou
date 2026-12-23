/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.MeanInequalities
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# Two-sided linear bounds on the two-loop defect

`Δ_{B₃}(q) = Σ (1 − q^{−2n}) / n³` satisfies `1 − q⁻² ≤ Δ_{B₃}(q) ≤ (π²/6)(1 − q⁻²)` for `q ≥ 1`.
The lower bound is the first term; the upper bound is Bernoulli's inequality
`1 − uⁿ ≤ n (1 − u)` summed against `1/n³`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent

theorem one_sub_le_deltaB3 {q : ℝ} (hq : 1 ≤ q) : 1 - (q ^ 2)⁻¹ ≤ deltaB3 q := by
  have h := (deltaB3_summable hq).sum_le_tsum (Finset.range 1)
    (fun n _ => deltaB3_term_nonneg hq n)
  simpa [deltaB3] using h

theorem deltaB3_le {q : ℝ} (hq : 1 ≤ q) :
    deltaB3 q ≤ Real.pi ^ 2 / 6 * (1 - (q ^ 2)⁻¹) := by
  have hz : HasSum (fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ) ^ 2) (Real.pi ^ 2 / 6) := by
    have h := (hasSum_nat_add_iff' 1).mpr hasSum_zeta_two
    simpa using h
  have hr := hz.mul_right (1 - (q ^ 2)⁻¹)
  rw [← hr.tsum_eq]
  refine (deltaB3_summable hq).tsum_le_tsum (fun n => ?_) hr.summable
  have hu0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hb := one_add_mul_le_pow (a := (q ^ 2)⁻¹ - 1) (by linarith) (n + 1)
  rw [show 1 + ((q ^ 2)⁻¹ - 1) = (q ^ 2)⁻¹ by ring] at hb
  have hn : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) := by positivity
  rw [div_le_iff₀ (by positivity)]
  have e : 1 / ((n + 1 : ℕ) : ℝ) ^ 2 * (1 - (q ^ 2)⁻¹) * ((n + 1 : ℕ) : ℝ) ^ 3
      = ((n + 1 : ℕ) : ℝ) * (1 - (q ^ 2)⁻¹) := by field_simp
  rw [e]
  linarith

end QOU.Archimedean.FormCTwoLoopIndependence

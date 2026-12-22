/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually

/-!
# `e^{2πi w β}` tends to `0` upwards, uniformly for bounded `Re w`

Archimedean step: T3 `expMul_small`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {w : ℂ}

/-- `e^{2πi w β}` tends to `0` upwards, uniformly for bounded `Re w`. -/
theorem expMul_small {β : ℂ} (hβ : 0 < β.re) (M : ℝ) {η : ℝ} (hη : 0 < η) :
    ∃ Y : ℝ, ∀ w : ℂ, 0 ≤ w.re → w.re ≤ M → Y ≤ w.im → ‖expMul β w‖ < η := by
  have h2 : Tendsto (fun y : ℝ => Real.exp (2 * Real.pi * (M * |β.im|)) * Real.exp (-(y * (2 * Real.pi * β.re))))
      atTop (𝓝 0) := by
    have : 0 < 2 * Real.pi * β.re := by positivity
    simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.atTop_mul_const this)).const_mul
      (Real.exp (2 * Real.pi * (M * |β.im|)))
  obtain ⟨Y, hY⟩ := eventually_atTop.1 (h2.eventually (gt_mem_nhds hη))
  refine ⟨Y, fun w h0 h1 h3 => lt_of_le_of_lt ?_ (hY _ h3)⟩
  unfold expMul
  rw [norm_exp, ← Real.exp_add]
  refine Real.exp_le_exp.2 ?_
  have h4 : (w * (2 * Real.pi * I * β)).re = 2 * Real.pi * (-(w.re * β.im)) + -(w.im * (2 * Real.pi * β.re)) := by
    simp; ring
  rw [h4]
  have h5 : -(w.re * β.im) ≤ M * |β.im| := by
    calc -(w.re * β.im) = w.re * -β.im := by ring
      _ ≤ w.re * |β.im| := by gcongr; exact neg_le_abs _
      _ ≤ _ := by gcongr
  have := Real.pi_pos
  gcongr

end Complex.Faddeev

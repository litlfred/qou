import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# Only the even part contributes to an integral over `[-1, 1]`

Archimedean step: T3 integral_even_part

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

theorem integral_even_part {f : ℝ → ℂ} (hf : Continuous f) :
    ∫ c in (-1 : ℝ)..1, f c = ∫ c in (-1 : ℝ)..1, (f c + f (-c)) / 2 := by
  have h : ∫ c in (-1 : ℝ)..1, f (-c) = ∫ c in (-1 : ℝ)..1, f c := by
    rw [intervalIntegral.integral_comp_neg]; simp
  have h2 : Continuous fun c : ℝ => f (-c) := hf.comp continuous_neg
  rw [intervalIntegral.integral_div, intervalIntegral.integral_add
    (hf.intervalIntegrable _ _) (h2.intervalIntegrable _ _), h]
  ring

end QOU.StandardModel.LambRealStateCut

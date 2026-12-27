import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.NoEvenExtension

/-!
# `FormCTwoLoopIndependence`: `deltaB3_exp_bounds`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 deltaB3_exp_bounds
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- Linear bounds of the defect in `x = log q`. -/
theorem deltaB3_exp_bounds {x : ℝ} (h0 : 0 < x) (h1 : x < 1 / 2) :
    1 * x ≤ deltaB3 (Real.exp x) ∧ deltaB3 (Real.exp x) ≤ Real.pi ^ 2 / 3 * x := by
  have hq : 1 ≤ Real.exp x := Real.one_le_exp h0.le
  have e : (Real.exp x ^ 2)⁻¹ = Real.exp (-(2 * x)) := by
    rw [← Real.exp_nat_mul, ← Real.exp_neg]; norm_num
  have hlo := one_sub_le_deltaB3 hq
  have hup := deltaB3_le hq
  rw [e] at hlo hup
  constructor
  · -- `e^{-2x} ≤ 1/(1+2x) ≤ 1 - x` for `0 < x ≤ 1/2`
    have h2 : Real.exp (-(2 * x)) * (1 + 2 * x) ≤ 1 := by
      have := Real.add_one_le_exp (2 * x)
      calc Real.exp (-(2 * x)) * (1 + 2 * x)
          ≤ Real.exp (-(2 * x)) * Real.exp (2 * x) :=
            mul_le_mul_of_nonneg_left (by linarith) (Real.exp_pos _).le
        _ = 1 := by rw [← Real.exp_add]; simp
    have h3 : Real.exp (-(2 * x)) ≤ 1 - x := by
      by_contra hc
      push_neg at hc
      nlinarith
    linarith
  · have h2 := Real.add_one_le_exp (-(2 * x))
    have hπ : 0 ≤ Real.pi ^ 2 / 6 := by positivity
    have := mul_le_mul_of_nonneg_left (show 1 - Real.exp (-(2 * x)) ≤ 2 * x by linarith) hπ
    linarith

end QOU.Archimedean.FormCTwoLoopIndependence

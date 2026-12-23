import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExistsPrimitive
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `LiWangRegulatorPeriods`, step 30 of 51: `exists_log_on_ball`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 exists_log_on_ball
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric

/-- A holomorphic logarithm on a disc. -/
theorem exists_log_on_ball {f : ℂ → ℂ} {c : ℂ} {r : ℝ} (hr : 0 < r) (hf : DifferentiableOn ℂ f (ball c r))
    (h0 : ∀ z ∈ ball c r, f z ≠ 0) : ∃ q : ℂ → ℂ, ∀ z ∈ ball c r, HasDerivAt q (deriv f z / f z) z ∧ exp
        (q z) = f z := by
  obtain ⟨F, hF⟩ := exists_primitive (hf.deriv isOpen_ball |>.div hf h0)
  have hd : ∀ z ∈ ball c r, HasDerivAt (fun z => f z * exp (-(F z))) 0 z := by
    intro z hz
    refine ((hf.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt.mul (hF z hz).neg.cexp).congr_deriv ?_
    have := h0 z hz
    simp only [Pi.div_apply]; field_simp; ring
  have hc : ∀ z ∈ ball c r, f z * exp (-(F z)) = f c * exp (-(F c)) := fun z hz =>
    (convex_ball c r).is_const_of_fderivWithin_eq_zero (𝕜 := ℂ)
      (fun y hy => (hd y hy).differentiableAt.differentiableWithinAt)
      (fun y hy => by
        rw [fderivWithin_of_isOpen isOpen_ball hy, (hd y hy).hasFDerivAt.fderiv]; ext; simp) hz
            (mem_ball_self hr)
  have hA : f c * exp (-(F c)) ≠ 0 := mul_ne_zero (h0 c (mem_ball_self hr)) (exp_ne_zero _)
  refine ⟨fun z => F z + log (f c * exp (-(F c))), fun z hz => ⟨(hF z hz).add_const _, ?_⟩⟩
  rw [exp_add, exp_log hA, ← hc z hz, mul_left_comm, ← exp_add, add_neg_cancel, exp_zero, mul_one]

end QOU.MassTheory.LiWangRegulatorPeriods

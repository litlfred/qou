import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.Defs
import Mathlib.Geometry.Manifold.MFDeriv.Basic

/-!
# `LiWangRegulatorPeriods`, step 49 of 51: `exp_log_add_argLW`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 exp_log_add_argLW
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff TensorProduct

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- `log|z| + i arg z`, with Li–Wang's branch of the argument, is a logarithm of `z`. -/
theorem exp_log_add_argLW (z : ℂ) (h : z ≠ 0) : exp ((Real.log ‖z‖ : ℝ) + (argLW z : ℝ) * I) = z := by
  have h1 : exp ((Real.log ‖z‖ : ℝ) + (arg z : ℝ) * I) = z := by
    have h2 := re_add_im (log z)
    rw [log_re, log_im] at h2
    rw [h2, exp_log h]
  unfold argLW; split_ifs
  · exact h1
  · push_cast; rw [add_mul, ← add_assoc, exp_add, h1, exp_two_pi_mul_I, mul_one]

end QOU.MassTheory.LiWangRegulatorPeriods

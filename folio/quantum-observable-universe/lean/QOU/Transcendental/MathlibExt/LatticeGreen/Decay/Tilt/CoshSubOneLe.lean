import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.HeatEq

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `cosh_sub_one_le`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem cosh_sub_one_le {u : ℝ} (hu : |u| ≤ 1) : cosh u - 1 ≤ u ^ 2 := by
  have h1 := abs_le.mp (abs_exp_sub_one_sub_id_le hu)
  have h2 := abs_le.mp (abs_exp_sub_one_sub_id_le (x := -u) (by rwa [abs_neg]))
  rw [cosh_eq]
  linarith [h1.2, h2.2, neg_sq u]

end Walk

end LatticeWalk.Decay

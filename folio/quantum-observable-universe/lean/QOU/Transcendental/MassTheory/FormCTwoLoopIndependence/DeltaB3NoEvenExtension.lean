import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.DeltaB3ExpBounds

/-!
# `FormCTwoLoopIndependence`: `deltaB3_no_even_extension`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 deltaB3_no_even_extension
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- **The defect has no differentiable bar-invariant extension through `q = 1`.** -/
theorem deltaB3_no_even_extension :
    ¬ ∃ F : ℝ → ℝ, (∀ x, F (-x) = F x) ∧ DifferentiableAt ℝ F 0 ∧
      ∃ ε > 0, ∀ x, 0 < x → x < ε → F x = deltaB3 (Real.exp x) :=
  no_even_extension one_pos (by norm_num : (0 : ℝ) < 1 / 2) fun _ h0 h1 => deltaB3_exp_bounds h0 h1

end QOU.Archimedean.FormCTwoLoopIndependence

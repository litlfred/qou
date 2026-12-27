import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.FormCSecondRoot

/-!
# `FormCTwoLoopIndependence`: `deriv_zero_of_even`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 deriv_zero_of_even
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- An even function has derivative `0` at `0`. -/
theorem deriv_zero_of_even {F : ℝ → ℝ} (he : ∀ x, F (-x) = F x) {F' : ℝ}
    (hF : HasDerivAt F F' 0) : F' = 0 := by
  have h1 : HasDerivAt (fun x => F (-x)) (F' * -1) 0 :=
    HasDerivAt.comp (0 : ℝ) (by simpa using hF) (hasDerivAt_neg 0)
  have h2 : (fun x => F (-x)) = F := funext he
  rw [h2] at h1
  have := h1.unique hF
  linarith

end QOU.Archimedean.FormCTwoLoopIndependence

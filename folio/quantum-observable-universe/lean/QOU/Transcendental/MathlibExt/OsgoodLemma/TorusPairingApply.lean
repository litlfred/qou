/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.OsgoodLemma.Defs

/-!
# The pairing is the iterated integral

Archimedean step: T3 `torusPairing_apply`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

attribute [local instance] Measure.Subtype.measureSpace

/-- The pairing is the iterated integral. -/
theorem torusPairing_apply (expNegIntegral : C(CircleParam × CircleParam, ℂ)) (k l : C(CircleParam, ℂ)) :
    torusPairing expNegIntegral k l = ∫ θ : CircleParam, k θ * ∫ φ : CircleParam, l φ * expNegIntegral (θ, φ) := by
  have : torusPairing expNegIntegral k l = ∫ p : CircleParam × CircleParam, k p.1 * l p.2 * expNegIntegral p := rfl
  rw [this, Measure.volume_eq_prod, integral_prod]
  · congr 1; ext θ; rw [← integral_const_mul]; congr 1; ext φ; ring
  · exact (Continuous.integrable_of_hasCompactSupport (by fun_prop) (HasCompactSupport.of_compactSpace _))

end Complex

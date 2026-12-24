import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Core.A4InterfaceMagnitudeAlgebra

/-!
# `A4InterfaceMagnitude`, step 1 of 9: `detG_eq_spectral_product`

Split from `QOU.Transcendental.MassTheory.A4InterfaceMagnitude` so that each module carries one archimedean step
(issue #12834). The file's overview is in `A4InterfaceMagnitude.lean`.

Archimedean step: T3 detG_eq_spectral_product
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-! ### The derived magnitude form `det(I + G) = (1 − 5m²)(1 − m²)` -/

/-- `det(I + G)` is exactly the product over the four spectral eigenvalues `{±m√5, ±m}`.
This is the derivation of `detG` from the exchange spectrum (not an assertion of a value):
`∏ (1 + λᵢ)` with `λ ∈ {m√5, −m√5, m, −m}` telescopes to `(1 − 5m²)(1 − m²)`. -/
theorem detG_eq_spectral_product (m : ℝ) :
    detG m = (1 + m * Real.sqrt 5) * (1 - m * Real.sqrt 5) * ((1 + m) * (1 - m)) := by
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  unfold detG
  linear_combination (m ^ 2 * (1 - m ^ 2)) * h5

/-! ### Positivity region and the derived ceiling `m < 1/√5` -/

/-! ### Convention-D naive magnitude is unphysical across the whole physical q-window -/

/-! ### The magnitude functional `b₄(m) = −ln det(I + G)` -/

end QOU.MassTheory.A4InterfaceMagnitude

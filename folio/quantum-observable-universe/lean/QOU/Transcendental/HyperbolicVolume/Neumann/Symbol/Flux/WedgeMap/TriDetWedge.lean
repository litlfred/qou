import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDetMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol

/-!
# The product of two 1-forms under a linear map: `triDet_wedge`

Archimedean step: T3 triDet_wedge
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- The product of two 1-forms on two vectors. -/
theorem triDet_wedge (a b : Fin 3 → ℂ) (v w : Fin 3 → ℝ) :
    triDet (wedge a b) v w = (∑ i, a i * v i) * (∑ i, b i * w i) - (∑ i, a i * w i) * ∑ i, b i * v i := by
  simp [triDet, wedge, Fin.sum_univ_three]; ring

end QOU.HyperbolicVolume.Neumann

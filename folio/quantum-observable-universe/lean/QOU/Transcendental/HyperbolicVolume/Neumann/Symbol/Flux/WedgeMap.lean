import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDetMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap.WedgeMul

/-!
# The product of two 1-forms under a linear map

Archimedean step: T3 wedge_map
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- **The product of two 1-forms under a linear map** `L`. -/
theorem wedge_map (L : (Fin 3 → ℝ) →L[ℝ] Fin 3 → ℝ) {a b a' b' : Fin 3 → ℂ} (ha : ∀ j, a j = ∑ i, a' i * (L (Pi.single j 1) i : ℂ))
    (hb : ∀ j, b j = ∑ i, b' i * (L (Pi.single j 1) i : ℂ)) (i : Fin 3) :
    (L.det : ℂ) * wedge a' b' i = ∑ j, (L (Pi.single j 1) i : ℂ) * wedge a b j := by
  rw [← triDet_partialPt_eq_det, show a = _ from funext ha, show b = _ from funext hb]
  exact wedge_mul (fun i j => L (Pi.single j 1) i) a' b' i

end QOU.HyperbolicVolume.Neumann

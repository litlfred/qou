import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDet
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply

/-!
# The determinant under a linear map: `triDet_partialPt_eq_det`

Archimedean step: T3 triDet_partialPt_eq_det
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

theorem triDet_partialPt_eq_det (L : (Fin 3 → ℝ) →L[ℝ] Fin 3 → ℝ) :
    triDet (fun i => (L (Pi.single 0 1) i : ℂ)) (L (Pi.single 1 1)) (L (Pi.single 2 1)) = (L.det : ℂ) := by
  rw [det_fin_three_apply]
  simp only [triDet]
  push_cast
  ring

end QOU.HyperbolicVolume.Neumann

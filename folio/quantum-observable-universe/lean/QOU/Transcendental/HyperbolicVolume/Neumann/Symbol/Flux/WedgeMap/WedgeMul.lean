import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDetMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap.TriDetWedge

/-!
# The product of two 1-forms under a linear map: `wedge_mul`

Archimedean step: T3 wedge_mul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

theorem wedge_mul (M : Fin 3 → Fin 3 → ℝ) (a b : Fin 3 → ℂ) (i : Fin 3) :
    triDet (fun i => (M i 0 : ℂ)) (fun i => M i 1) (fun i => M i 2) * wedge a b i =
      ∑ j, (M i j : ℂ) * wedge (fun j => ∑ i, a i * M i j) (fun j => ∑ i, b i * M i j) j := by
  fin_cases i <;> simp [triDet, wedge, Fin.sum_univ_three] <;> ring

end QOU.HyperbolicVolume.Neumann

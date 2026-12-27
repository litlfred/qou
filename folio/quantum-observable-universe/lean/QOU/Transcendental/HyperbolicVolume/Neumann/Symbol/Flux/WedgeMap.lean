import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDetMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol

/-!
# The product of two 1-forms under a linear map

Archimedean step: T3 wedge_map
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- The product of two 1-forms on two vectors. -/
theorem triDet_wedge (a b : Fin 3 → ℂ) (v w : Fin 3 → ℝ) :
    triDet (wedge a b) v w = (∑ i, a i * v i) * (∑ i, b i * w i) - (∑ i, a i * w i) * ∑ i, b i * v i := by
  simp [triDet, wedge, Fin.sum_univ_three]; ring

theorem wedge_mul (M : Fin 3 → Fin 3 → ℝ) (a b : Fin 3 → ℂ) (i : Fin 3) :
    triDet (fun i => (M i 0 : ℂ)) (fun i => M i 1) (fun i => M i 2) * wedge a b i =
      ∑ j, (M i j : ℂ) * wedge (fun j => ∑ i, a i * M i j) (fun j => ∑ i, b i * M i j) j := by
  fin_cases i <;> simp [triDet, wedge, Fin.sum_univ_three] <;> ring

/-- **The product of two 1-forms under a linear map** `L`. -/
theorem wedge_map (L : (Fin 3 → ℝ) →L[ℝ] Fin 3 → ℝ) {a b a' b' : Fin 3 → ℂ} (ha : ∀ j, a j = ∑ i, a' i * (L (Pi.single j 1) i : ℂ))
    (hb : ∀ j, b j = ∑ i, b' i * (L (Pi.single j 1) i : ℂ)) (i : Fin 3) :
    (L.det : ℂ) * wedge a' b' i = ∑ j, (L (Pi.single j 1) i : ℂ) * wedge a b j := by
  rw [← triDet_partialPt_eq_det, show a = _ from funext ha, show b = _ from funext hb]
  exact wedge_mul (fun i j => L (Pi.single j 1) i) a' b' i

end QOU.HyperbolicVolume.Neumann

/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ChernSimonsForm.HasDerivAtTotal

/-!
# The Chern–Simons integral of an abelian flat connection

Archimedean step: T3 `totalIntegral_eq_zero`
-/

set_option autoImplicit false

open MeasureTheory Set QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸] {ι : Type*} [Fintype ι]

/-- **For an abelian flat connection** the integral of the Chern–Simons form is `0`. -/
theorem totalIntegral_eq_zero (τ : 𝔸 →L[ℂ] ℂ) {a : ι → ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸} {t : ℝ}
    (hf : ∀ c, IsFlat (a c)) (hc : ∀ c x i j, Commute (a c (t, x) i) (a c (t, x) j)) :
    totalIntegral τ a t = 0 := by
  refine Finset.sum_eq_zero fun c _ => ?_
  rw [cubeIntegral, integral_congr_ae (g := fun _ => (0 : ℂ)), integral_zero]
  refine Filter.Eventually.of_forall fun x => ?_
  have h1 : ∀ i j, a c (t, x) i * a c (t, x) j - a c (t, x) j * a c (t, x) i = 0 := fun i j =>
    sub_eq_zero.2 (hc c x i j).eq
  have h2 : ∀ i j, jet (a c) (t, x) i j - jet (a c) (t, x) j i = 0 := fun i j => by
    have h := hf c (t, x) i j
    rwa [curvature, h1, add_zero] at h
  beta_reduce
  rw [density, h2, h2, h2, h1]
  simp

end MathlibExt.ChernSimonsForm

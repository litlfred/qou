/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ChernSimonsForm.FderivDensity

/-!
# The divergence of the flux

Archimedean step: T3 `sum_fderiv_flux`
-/

set_option autoImplicit false

open QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸]

/-- The divergence in space of the flux of two families of one-forms. -/
theorem sum_fderiv_flux (τ : 𝔸 →L[ℂ] ℂ) {a b : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸}
    {p : ℝ × (Fin 3 → ℝ)} (ha : ∀ j, DifferentiableAt ℝ (fun q => a q j) p)
    (hb : ∀ j, DifferentiableAt ℝ (fun q => b q j) p) :
    ∑ i, fderiv ℝ (fun q => flux τ.toLinearMap.toAddMonoidHom (a q) (b q) i) p (0, Pi.single i 1) =
      fluxDiv τ.toLinearMap.toAddMonoidHom (a p) (b p) (jet a p) (jet b p) := by
  have hτ : ∀ {f : ℝ → 𝔸} {f' : 𝔸}, HasDerivAt f f' 0 →
      HasDerivAt (fun s => τ.toLinearMap.toAddMonoidHom (f s)) (τ.toLinearMap.toAddMonoidHom f')
          0 := fun h =>
    (τ.restrictScalars ℝ).hasFDerivAt.comp_hasDerivAt 0 h
  have hA := fun i j => hasDerivAt_line (ha j) (0, Pi.single i 1)
  have hB := fun i j => hasDerivAt_line (hb j) (0, Pi.single i 1)
  have key : ∀ i j k, fderiv ℝ (fun q =>
      τ.toLinearMap.toAddMonoidHom (a q j * b q k - a q k * b q j)) p
      (0, Pi.single i 1) = τ.toLinearMap.toAddMonoidHom (jet a p i j * b p k + a p j * jet b p i k -
        (jet a p i k * b p j + a p k * jet b p i j)) := fun i j k => by
    have h1 := hτ (((hA i j).mul (hB i k)).sub ((hA i k).mul (hB i j)))
    have h2 := hasDerivAt_line (p := p)
      (f := fun q => τ.toLinearMap.toAddMonoidHom (a q j * b q k - a q k * b q j))
      ((τ.restrictScalars ℝ).differentiableAt.comp p
        (((ha j).mul (hb k)).sub ((ha k).mul (hb j)))) (0, Pi.single i 1)
    rw [h2.unique h1]
    simp only [zero_smul, add_zero]
    rfl
  rw [Fin.sum_univ_three]
  exact congrArg₂ _ (congrArg₂ _ (key 0 2 1) (key 1 0 2)) (key 2 1 0)

end MathlibExt.ChernSimonsForm

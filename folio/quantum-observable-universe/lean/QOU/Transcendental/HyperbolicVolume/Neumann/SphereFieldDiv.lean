import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereCoeff
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The radial 2-form on the unit quaternions, pulled back to `ℝ³`

Let `X` be a map from an open set of `ℝ³` to the unit quaternions, and `ψ` a function of one variable. The field `sphereField ψ X` is the
vector field of the pullback of `ψ(x₀) (x₁ dx₂∧dx₃ + x₂ dx₃∧dx₁ + x₃ dx₁∧dx₂)`. Its divergence is `3 x₀ ψ - (1 - x₀²) ψ'` times the
pullback of the volume form.

Archimedean step: T3 div_sphereField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm

/-- The vector field of the form. -/
noncomputable def sphereField (ψ : ℝ → ℝ) (X : (Fin 3 → ℝ) → Fin 4 → ℝ) (p : Fin 3 → ℝ) : Fin 3 → ℂ :=
  ![(sphereCoeff ψ X 1 2 p : ℂ), (sphereCoeff ψ X 2 0 p : ℂ), (sphereCoeff ψ X 0 1 p : ℂ)]

/-- **The divergence of the radial field.** -/
theorem div_sphereField {ψ : ℝ → ℝ} {X : (Fin 3 → ℝ) → Fin 4 → ℝ} {p : Fin 3 → ℝ} (hψ : DifferentiableAt ℝ ψ (X p 0))
    (hX : ∀ i, ContDiffAt ℝ 2 (fun q => X q i) p) (h1 : ∀ᶠ q in 𝓝 p, dot (X q) (X q) = 1) :
    div (sphereField ψ X) p =
      ((3 * X p 0 * ψ (X p 0) - (1 - X p 0 ^ 2) * deriv ψ (X p 0)) * sig (X p) (dX X p 0) (dX X p 1) (dX X p 2) : ℝ) := by
  have hsym : ∀ k l, ddX X p k l = ddX X p l k := fun k l => funext fun i => (hX i).isSymmSndFDerivAt (by simp) _ _
  have hdot := dot_dX (fun i => (hX i).differentiableAt (by norm_num)) h1
  have h4 := hasFDerivAt_sphereCoeff hψ hX
  have h5 : ∀ k l m, fderiv ℝ (fun q => (sphereCoeff ψ X k l q : ℂ)) p (Pi.single m 1) =
      (fderiv ℝ (sphereCoeff ψ X k l) p (Pi.single m 1) : ℝ) := fun k l m =>
    congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single m 1)) (Complex.ofRealCLM.hasFDerivAt.comp p (h4 k l m).1.hasFDerivAt).fderiv
  have h6 : div (sphereField ψ X) p = fderiv ℝ (fun q => (sphereCoeff ψ X 1 2 q : ℂ)) p (Pi.single 0 1) +
    fderiv ℝ (fun q => (sphereCoeff ψ X 2 0 q : ℂ)) p (Pi.single 1 1) +
      fderiv ℝ (fun q => (sphereCoeff ψ X 0 1 q : ℂ)) p (Pi.single 2 1) := Fin.sum_univ_three _
  rw [h6, h5, h5, h5, (h4 _ _ _).2, (h4 _ _ _).2, (h4 _ _ _).2, hsym 1 0, hsym 2 0, hsym 2 1,
    ← div_radial h1.self_of_nhds (hdot 0) (hdot 1) (hdot 2)]
  norm_cast
  simp only [tri, tail, vec_zero, vec_one, vec_two]
  ring

end QOU.HyperbolicVolume.Neumann

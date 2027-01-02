/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.MathlibExt.ChernSimonsForm.HasDerivAtDensity
import QOU.Transcendental.MathlibExt.ChernSimonsForm.HasDerivAtLine

/-!
# The Chern–Simons form of a family of connections on a cube

Archimedean step: T3 `fderiv_density_eq`
-/

set_option autoImplicit false

open QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸]

/-- The derivatives `∂ᵢ aⱼ` in space of a family of connections; time is the first variable. -/
noncomputable def jet (a : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) (p : ℝ × (Fin 3 → ℝ)) (i j : Fin 3) : 𝔸 :=
  fderiv ℝ (fun q => a q j) p (0, Pi.single i 1)

/-- The derivative in time of a family of connections. -/
noncomputable def velocity (a : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) (p : ℝ × (Fin 3 → ℝ)) (j : Fin 3) :
    𝔸 :=
  fderiv ℝ (fun q => a q j) p (1, 0)

/-- A family of flat connections. -/
def IsFlat (a : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) : Prop :=
  ∀ p i j, curvature (a p) (jet a p) i j = 0

/-- **For a family of flat connections** the derivative in time of the density of the Chern–Simons
form is the divergence of the flux. -/
theorem fderiv_density_eq (τ : 𝔸 →L[ℂ] ℂ) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    {a : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸} (ha : ∀ j, ContDiff ℝ 2 fun p => a p j) (hf : IsFlat a)
    (hg : Differentiable ℝ fun p => density τ.toLinearMap.toAddMonoidHom (a p) (jet a p))
    (p : ℝ × (Fin 3 → ℝ)) :
    fderiv ℝ (fun p => density τ.toLinearMap.toAddMonoidHom (a p) (jet a p)) p (1, 0) =
      fluxDiv τ.toLinearMap.toAddMonoidHom (a p) (velocity a p) (jet a p) (jet (velocity a) p) := by
  have hd : ∀ j, Differentiable ℝ (fderiv ℝ fun p => a p j) := fun j =>
    ((ha j).fderiv_right (m := 1) (by norm_num)).differentiable one_ne_zero
  have hsymm : ∀ i j, fderiv ℝ (fun q => jet a q i j) p (1, 0) = jet (velocity a) p i j := by
    intro i j
    have hs := ((ha j).contDiffAt (x := p)).isSymmSndFDerivAt (by simp)
    have e : ∀ v w, fderiv ℝ (fun q => fderiv ℝ (fun q => a q j) q v) p w =
        fderiv ℝ (fderiv ℝ fun q => a q j) p w v := fun v w => by
      rw [fderiv_clm_apply (hd j p) (differentiableAt_const v)]
      simp
    show fderiv ℝ (fun q => fderiv ℝ (fun q => a q j) q (0, Pi.single i 1)) p (1, 0) =
      fderiv ℝ (fun q => fderiv ℝ (fun q => a q j) q (1, 0)) p (0, Pi.single i 1)
    rw [e, e]
    exact hs _ _
  have h1 := hasDerivAt_line (hg p) (1, 0)
  have h2 := hasDerivAt_density τ (A := fun s => a (p + s • (1, 0)))
    (D := fun s => jet a (p + s • (1, 0))) (t := 0) (B := velocity a p)
    (E := jet (velocity a) p) (fun j =>
        hasDerivAt_line (((ha j).differentiable (by norm_num)) p) (1, 0)) fun i j => by
      rw [← hsymm]
      exact hasDerivAt_line ((hd j p).clm_apply (differentiableAt_const _)) (1, 0)
  rw [h1.unique h2]
  simp only [zero_smul, add_zero]
  exact variation_eq_fluxDiv hτ (hf p) _ _

end MathlibExt.ChernSimonsForm

import Mathlib.Analysis.Calculus.ContDiff.Comp
import QOU.Transcendental.HyperbolicVolume.Neumann.DotTangent
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# The derivative of the coefficients of the radial 2-form

Archimedean step: T3 hasFDerivAt_sphereCoeff
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm

/-- The coefficients of the form. -/
noncomputable def sphereCoeff (ψ : ℝ → ℝ) (X : (Fin 3 → ℝ) → Fin 4 → ℝ) (k l : Fin 3) (p : Fin 3 → ℝ) : ℝ :=
  ψ (X p 0) * tri (tail (X p)) (tail (dX X p k)) (tail (dX X p l))

/-- The second derivatives of `X`. -/
noncomputable def ddX (X : (Fin 3 → ℝ) → Fin 4 → ℝ) (p : Fin 3 → ℝ) (k l : Fin 3) : Fin 4 → ℝ :=
  fun i => fderiv ℝ (fderiv ℝ (fun q => X q i)) p (Pi.single k 1) (Pi.single l 1)

theorem hasFDerivAt_sphereCoeff {ψ : ℝ → ℝ} {X : (Fin 3 → ℝ) → Fin 4 → ℝ} {p : Fin 3 → ℝ} (hψ : DifferentiableAt ℝ ψ (X p 0))
    (hX : ∀ i, ContDiffAt ℝ 2 (fun q => X q i) p) (k l m : Fin 3) : DifferentiableAt ℝ (sphereCoeff ψ X k l) p ∧
      fderiv ℝ (sphereCoeff ψ X k l) p (Pi.single m 1) =
      deriv ψ (X p 0) * dX X p m 0 * tri (tail (X p)) (tail (dX X p k)) (tail (dX X p l)) +
        ψ (X p 0) * (tri (tail (dX X p m)) (tail (dX X p k)) (tail (dX X p l)) + tri (tail (X p)) (tail (ddX X p m k)) (tail (dX X p l)) +
          tri (tail (X p)) (tail (dX X p k)) (tail (ddX X p m l))) := by
  have d1 : ∀ i, HasFDerivAt (fun q => X q i) (fderiv ℝ (fun q => X q i) p) p := fun i => ((hX i).differentiableAt (by norm_num)).hasFDerivAt
  have h2 : ∀ i, DifferentiableAt ℝ (fderiv ℝ (fun q => X q i)) p := fun i =>
    ((hX i).fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have h3 : ∀ l i, HasFDerivAt (fun q => dX X q l i) ((fderiv ℝ (fderiv ℝ (fun q => X q i)) p).flip (Pi.single l 1)) p :=
    fun l i => ((ContinuousLinearMap.apply ℝ ℝ (Pi.single l (1 : ℝ) : Fin 3 → ℝ)).hasFDerivAt.comp p (h2 i).hasFDerivAt).congr_fderiv rfl
  have hψ' : HasFDerivAt (fun q => ψ (X q 0)) (deriv ψ (X p 0) • fderiv ℝ (fun q => X q 0) p) p := hψ.hasDerivAt.comp_hasFDerivAt p (d1 0)
  have m1 := (d1 1).mul (((h3 k 2).mul (h3 l 3)).sub ((h3 k 3).mul (h3 l 2)))
  have m2 := (h3 k 1).mul (((d1 2).mul (h3 l 3)).sub ((d1 3).mul (h3 l 2)))
  have m3 := (h3 l 1).mul (((d1 2).mul (h3 k 3)).sub ((d1 3).mul (h3 k 2)))
  have e0 := hψ'.mul ((m1.sub m2).add m3)
  have e := e0.congr_of_eventuallyEq (f₁ := sphereCoeff ψ X k l) (Eventually.of_forall fun q => rfl)
  refine ⟨e.differentiableAt, ?_⟩
  rw [e.fderiv]
  simp only [_root_.add_apply, _root_.sub_apply, _root_.smul_apply, ContinuousLinearMap.flip_apply,
    smul_eq_mul, tri, tail, vec_zero, vec_one, vec_two, ddX, Pi.mul_apply, Pi.sub_apply, Pi.add_apply]
  simp only [dX]
  ring

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.DetSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump

/-!
# `contDiffAt_conj`

A smooth map that preserves the orientation keeps both properties when it is conjugated by an element of `Γ`.

Archimedean step: T1 contDiffAt_conj
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The conjugate of a smooth map that preserves the orientation is smooth and preserves the orientation. -/
theorem contDiffAt_conj {Γ : Subgroup SL2C} (γ : Γ) {F : (Fin 3 → ℝ) → Fin 3 → ℝ} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace)
    (hF : ContDiffAt ℝ 2 F (γ • p)) (hU : F (γ • p) ∈ upperHalfSpace) (hd : 0 < (fderiv ℝ F (γ • p)).det) :
    ContDiffAt ℝ 2 (fun x => γ⁻¹ • F (γ • x)) p ∧ 0 < (fderiv ℝ (fun x => γ⁻¹ • F (γ • x)) p).det := by
  have c1 := contDiffAt_smul γ hp
  have c3 := contDiffAt_smul γ⁻¹ hU
  have c4 : ContDiffAt ℝ 2 (fun x => F (γ • x)) p := hF.comp p c1
  refine ⟨ContDiffAt.comp (g := fun x => γ⁻¹ • x) p c3 c4, ?_⟩
  have d1 : fderiv ℝ (fun x => F (γ • x)) p = (fderiv ℝ F (γ • p)).comp (fderiv ℝ (fun x => γ • x) p) :=
    fderiv_comp p (hF.differentiableAt (by norm_num)) (c1.differentiableAt (by norm_num))
  have d2 : fderiv ℝ (fun x => γ⁻¹ • F (γ • x)) p = (fderiv ℝ (fun x => γ⁻¹ • x) (F (γ • p))).comp (fderiv ℝ (fun x => F (γ • x)) p) :=
    fderiv_comp (g := fun x => γ⁻¹ • x) p (c3.differentiableAt (by norm_num)) (c4.differentiableAt (by norm_num))
  have hm : ∀ L M : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ), (L.comp M).det = L.det * M.det := fun L M => LinearMap.det_comp _ _
  rw [d2, d1, hm, hm]
  exact mul_pos (det_fderiv_smul_pos (γ⁻¹ : Γ) hU) (mul_pos hd (det_fderiv_smul_pos γ hp))

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul

/-!
# The area of a fundamental domain of a subgroup of a reflection group

Archimedean step: T3 `IsWallSystem.exists_matrix`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory CoxeterChamber

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

/-- Every element of the reflection group acts as a matrix of determinant `1` or `-1`. -/
theorem IsWallSystem.exists_matrix (w : M.Group) :
    letI := h.action
    ∃ g : GL (Fin 2) ℝ, |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1 ∧ ∀ z : ℍ, w • z = g • z := by
  letI := h.action
  have hdet : ∀ g : GL (Fin 2) ℝ, g 0 0 * g 1 1 - g 0 1 * g 1 0 = g.det.val := by
    intro g; rw [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_fin_two]
  have hw : w ∈ Subgroup.closure (Set.range M.toCoxeterSystem.simple) := by
    rw [M.toCoxeterSystem.subgroup_closure_range_simple]; trivial
  induction hw using Subgroup.closure_induction with
  | mem _ hs =>
    obtain ⟨i, rfl⟩ := hs
    exact ⟨_, refl_abs (n i) (h.self i), h.simple_smul i⟩
  | one => exact ⟨1, by simp, fun z => by rw [one_smul, one_smul]⟩
  | mul u v _ _ hu hv =>
    obtain ⟨g, h1, h2⟩ := hu
    obtain ⟨k, h3, h4⟩ := hv
    refine ⟨g * k, ?_, fun z => by rw [MulAction.mul_smul, MulAction.mul_smul, h4, h2]⟩
    rw [hdet] at h1 h3 ⊢
    rw [map_mul, Units.val_mul, abs_mul, h1, h3, one_mul]
  | inv u _ hu =>
    obtain ⟨g, h1, h2⟩ := hu
    refine ⟨g⁻¹, ?_, fun z => ?_⟩
    · rw [hdet] at h1 ⊢
      rw [map_inv, Units.val_inv_eq_inv_val, abs_inv, h1, inv_one]
    · rw [inv_smul_eq_iff, h2, smul_inv_smul]

end MathlibExt.UpperHalfPlaneWall

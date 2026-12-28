import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.HypAreaLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsEigenContinuous
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.ExistsSymmetric

/-!
# Eigenfunctions with a character, and the reflection group of a triangle

Archimedean step: T3 `IsEvenPart.exists_mem_or`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber
open scoped MatrixGroups

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

variable {h} {Γ : Subgroup SL(2, ℝ)} {b : B} (hΓ : IsEvenPart h Γ b)
include hΓ

/-- `W` is the union of `Γ` and `Γ` times one reflection. -/
theorem IsEvenPart.exists_mem_or (w : M.Group) : letI := h.action
    ∃ g ∈ Γ, (∀ z : ℍ, w • z = g • z) ∨ ∀ z : ℍ, w • z = g • h.r b z := by
  letI := h.action
  refine M.toCoxeterSystem.simple_induction_right (p := fun w => ∃ g ∈ Γ,
    (∀ z : ℍ, w • z = g • z) ∨ ∀ z : ℍ, w • z = g • h.r b z) w
    ⟨1, one_mem _, Or.inl fun z => by simp⟩ ?_
  rintro w i ⟨g, hg, h1⟩
  obtain ⟨k, hk, h2⟩ := hΓ.exists_mem i
  rcases h1 with h1 | h1
  · refine ⟨g * k, mul_mem hg hk, Or.inr fun z => ?_⟩
    rw [MulAction.mul_smul, MulAction.mul_smul, h1, h.simple_smul, ← h2, h.r_r]
  · refine ⟨g * k⁻¹, mul_mem hg (inv_mem hk), Or.inl fun z => ?_⟩
    rw [MulAction.mul_smul, MulAction.mul_smul, h1, h.simple_smul]
    congr 1
    rw [eq_inv_smul_iff, ← h2, h.r_r, h.r_r]

end MathlibExt.UpperHalfPlaneWall

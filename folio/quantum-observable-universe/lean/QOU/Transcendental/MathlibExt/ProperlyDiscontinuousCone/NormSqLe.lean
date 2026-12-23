import Mathlib.Analysis.CStarAlgebra.Basic
import QOU.Transcendental.MathlibExt.CutoffExistence
import QOU.Transcendental.MathlibExt.HermitianSquares

/-!
# Discrete groups of units act properly discontinuously on the cone of Hermitian squares, step 1 of 2: `norm_sq_le`

The overview is in `QOU.Transcendental.MathlibExt.ProperlyDiscontinuousCone`.

Archimedean step: T3 `HermitianSquares.norm_sq_le`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable {Γ A : Type} [Group Γ] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [CompleteSpace A]

omit [CompleteSpace A] in
/-- The norm of `g` is bounded in terms of `g a g*` and `a⁻¹`. -/
theorem norm_sq_le (g : Aˣ) {a : Herm A} (ha : a ∈ squares A) :
    ‖(g : A)‖ ^ 2 ≤ ‖(sandwich (g : A) (star (g : A)) a : A)‖ * ‖Ring.inverse (a : A)‖ := by
  obtain ⟨h, hh⟩ := ha
  have h₁ : ‖(g : A) * h‖ * ‖(g : A) * h‖ = ‖(sandwich (g : A) (star (g : A)) a : A)‖ := by
    rw [← CStarRing.norm_self_mul_star, coe_sandwich, hh, star_mul]
    simp only [mul_assoc]
  have h₂ : ‖((h⁻¹ : Aˣ) : A)‖ * ‖((h⁻¹ : Aˣ) : A)‖ = ‖Ring.inverse (a : A)‖ := by
    rw [← CStarRing.norm_star_mul_self, hh, ← Units.coe_star h, ← Units.val_mul,
      Ring.inverse_unit, mul_inv_rev, Units.val_mul, ← star_inv, Units.coe_star]
  have h₃ : ‖(g : A)‖ ≤ ‖(g : A) * h‖ * ‖((h⁻¹ : Aˣ) : A)‖ := by
    have h := norm_mul_le ((g : A) * h) ((h⁻¹ : Aˣ) : A)
    rwa [mul_assoc, Units.mul_inv, mul_one] at h
  calc ‖(g : A)‖ ^ 2 ≤ (‖(g : A) * h‖ * ‖((h⁻¹ : Aˣ) : A)‖) ^ 2 :=
        pow_le_pow_left₀ (norm_nonneg _) h₃ 2
    _ = (‖(g : A) * h‖ * ‖(g : A) * h‖) * (‖((h⁻¹ : Aˣ) : A)‖ * ‖((h⁻¹ : Aˣ) : A)‖) := by ring
    _ = _ := by rw [h₁, h₂]

end MathlibExt.HermitianSquares

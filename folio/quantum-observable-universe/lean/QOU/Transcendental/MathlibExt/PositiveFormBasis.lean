import Mathlib.Data.Real.Sqrt
import Mathlib.LinearAlgebra.QuadraticForm.Basic

/-!
# Orthonormal bases for positive definite symmetric bilinear forms

A positive definite symmetric bilinear form on a finite-dimensional real vector space has an
orthonormal basis.  This version does not need a norm on the space, so it can be used on a space that
has a different norm.

* `PositiveFormBasis.exists_basis`: the statement.

Archimedean step: T2 `PositiveFormBasis.exists_basis`
-/

namespace MathlibExt.PositiveFormBasis

variable {V : Type*} [AddCommGroup V] [Module ℝ V] {B : LinearMap.BilinForm ℝ V}

/-- **A positive definite form has an orthonormal basis**, obtained from an orthogonal basis by
division by the lengths. -/
theorem exists_basis [FiniteDimensional ℝ V] (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x) :
    ∃ v b : Module.Basis (Fin (Module.finrank ℝ V)) ℝ V, (∀ i, b i = (√(B (v i) (v i)))⁻¹ • v i) ∧
      ∀ i j, B (b i) (b j) = if i = j then 1 else 0 := by
  have : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
  obtain ⟨v, hv⟩ := LinearMap.BilinForm.exists_orthogonal_basis (B := B) ⟨hB⟩
  have hr (i) : 0 < (√(B (v i) (v i)))⁻¹ := inv_pos.2 (Real.sqrt_pos.2 (hpos _ (v.ne_zero i)))
  refine ⟨v, v.isUnitSMul fun i => (hr i).ne'.isUnit, fun i => v.isUnitSMul_apply _ i, fun i j => ?_⟩
  rw [Module.Basis.isUnitSMul_apply, Module.Basis.isUnitSMul_apply, map_smul, map_smul,
    LinearMap.smul_apply, smul_eq_mul, smul_eq_mul]
  split_ifs with h
  · subst h
    rw [← mul_assoc, ← mul_inv, Real.mul_self_sqrt (hpos _ (v.ne_zero i)).le,
      inv_mul_cancel₀ (hpos _ (v.ne_zero i)).ne']
  · rw [show B (v i) (v j) = 0 from hv h, mul_zero, mul_zero]

end MathlibExt.PositiveFormBasis

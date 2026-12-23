import Mathlib.Data.Real.Sqrt
import Mathlib.LinearAlgebra.QuadraticForm.Basic

/-!
# Orthonormal bases for positive definite symmetric bilinear forms

A positive definite symmetric bilinear form on a finite-dimensional real vector space has an
orthonormal basis.  This version does not need a norm on the space, so it can be used on a space that
has a different norm.

* `PositiveFormBasis.exists_basis`: the statement.
* `PositiveFormBasis.sum_smul_eq`: the expansion of a vector.
-/

namespace MathlibExt.PositiveFormBasis

variable {V : Type*} [AddCommGroup V] [Module ℝ V] {B : LinearMap.BilinForm ℝ V}

/-- **A positive definite form has an orthonormal basis.** -/
theorem exists_basis [FiniteDimensional ℝ V] (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x) :
    ∃ b : Module.Basis (Fin (Module.finrank ℝ V)) ℝ V, ∀ i j, B (b i) (b j) = if i = j then 1 else 0 := by
  have : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
  obtain ⟨v, hv⟩ := LinearMap.BilinForm.exists_orthogonal_basis (B := B) ⟨hB⟩
  have hr (i) : 0 < (√(B (v i) (v i)))⁻¹ := inv_pos.2 (Real.sqrt_pos.2 (hpos _ (v.ne_zero i)))
  refine ⟨v.isUnitSMul fun i => (hr i).ne'.isUnit, fun i j => ?_⟩
  rw [Module.Basis.isUnitSMul_apply, Module.Basis.isUnitSMul_apply, map_smul, map_smul,
    LinearMap.smul_apply, smul_eq_mul, smul_eq_mul]
  split_ifs with h
  · subst h
    rw [← mul_assoc, ← mul_inv, Real.mul_self_sqrt (hpos _ (v.ne_zero i)).le,
      inv_mul_cancel₀ (hpos _ (v.ne_zero i)).ne']
  · rw [show B (v i) (v j) = 0 from hv h, mul_zero, mul_zero]

/-- The expansion of a vector in an orthonormal basis. -/
theorem sum_smul_eq {ι : Type*} [Fintype ι] [DecidableEq ι] {b : Module.Basis ι ℝ V}
    (hb : ∀ i j, B (b i) (b j) = if i = j then 1 else 0) (x : V) : ∑ i, B x (b i) • b i = x := by
  have h (i : ι) : B x (b i) = b.repr x i := by
    conv_lhs => rw [← b.sum_repr x]
    rw [map_sum, LinearMap.sum_apply]
    simp only [map_smul, LinearMap.smul_apply, hb, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
  simp only [h, b.sum_repr]

end MathlibExt.PositiveFormBasis

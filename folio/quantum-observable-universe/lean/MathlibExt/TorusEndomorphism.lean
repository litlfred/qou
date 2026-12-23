import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-!
# Endomorphisms of the torus given by integer matrices

The endomorphism `x ↦ A x` of `(ℝ/ℤ)^ι`. It pulls the character of index `v` back to the character of
index `v A`, and it is onto when `det A ≠ 0`. Bean qou-pddf.
-/

set_option autoImplicit false

namespace LatticeGreen

open UnitAddTorus

variable {ι : Type*} [Fintype ι]

/-- The endomorphism of the torus given by an integer matrix. -/
noncomputable def torusHom (A : Matrix ι ι ℤ) : UnitAddTorus ι →+ UnitAddTorus ι where
  toFun x i := ∑ j, A i j • x j
  map_zero' := by ext; simp
  map_add' x y := by ext i; simp [Finset.sum_add_distrib]

/-- Pulling a character back along the endomorphism multiplies its index by the matrix. -/
theorem mFourier_torusHom (A : Matrix ι ι ℤ) (v : ι → ℤ) (x : UnitAddTorus ι) :
    mFourier v (torusHom A x) = mFourier (Matrix.vecMul v A) x := by
  have hz : ∀ (n : ℤ) (y : UnitAddCircle), fourier n y = AddCircle.toCircle (n • y) := fun _ _ =>
    fourier_apply
  have hsum : ∀ (s : Finset ι) (g : ι → UnitAddCircle),
      ((AddCircle.toCircle (∑ i ∈ s, g i) : Circle) : ℂ) = ∏ i ∈ s, (AddCircle.toCircle (g i) : ℂ) := by
    classical
    intro s g
    induction s using Finset.induction_on with
    | empty => simp
    | insert a s ha ih => rw [Finset.sum_insert ha, Finset.prod_insert ha, AddCircle.toCircle_add,
        Circle.coe_mul, ih]
  change ∏ i, fourier (v i) (∑ j, A i j • x j) = ∏ j, fourier (∑ i, v i * A i j) (x j)
  simp only [hz, ← hsum, Finset.smul_sum, Finset.sum_smul, smul_smul]
  rw [Finset.sum_comm]

/-- A matrix of nonzero determinant gives a surjection. -/
theorem surjective_torusHom [DecidableEq ι] {A : Matrix ι ι ℤ} (hA : A.det ≠ 0) :
    Function.Surjective (torusHom A) := by
  intro u
  choose r hr using fun i => QuotientAddGroup.mk_surjective (u i)
  set B : Matrix ι ι ℝ := A.map (Int.cast : ℤ → ℝ)
  have hB : IsUnit B.det := by
    have : B.det = (A.det : ℝ) := by simpa [B] using (Int.castRingHom ℝ).map_det A |>.symm
    rw [this]; exact isUnit_iff_ne_zero.2 (by exact_mod_cast hA)
  refine ⟨fun j => ((B⁻¹.mulVec r) j : ℝ), funext fun i => ?_⟩
  have h : B.mulVec (B⁻¹.mulVec r) i = r i := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hB, Matrix.one_mulVec]
  rw [← hr i]
  change ∑ j, A i j • (((B⁻¹.mulVec r) j : ℝ) : UnitAddCircle) = ((r i : ℝ) : UnitAddCircle)
  rw [← h]
  simp only [Matrix.mulVec, dotProduct, B, Matrix.map_apply, ← AddCircle.coe_zsmul, zsmul_eq_mul]
  exact (map_sum (QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℝ))) _ _).symm

end LatticeGreen

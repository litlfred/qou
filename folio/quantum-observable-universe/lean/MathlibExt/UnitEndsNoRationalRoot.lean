import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.LinearAlgebra.Matrix.Block

/-!
# Unit end coefficients and anti-triangular determinants

Two generic steps used for the bad values of `q` of the exterior cube at `λ = −1`.

* `UnitEnds.isUnit_of_homogeneous_root`: if a polynomial over a commutative ring has unit
  constant and leading coefficients, and `a / b` is a root written homogeneously with `a, b`
  coprime, then `a` and `b` are units. Over `ℤ` this says: the only rational roots are `±1`.
* `UnitEnds.isUnit_det_of_antiTriangular`: a square matrix that vanishes above the
  anti-diagonal (`i + j + 1 < k`) and has units on it has unit determinant.

Ring-first: no field, no fractions.
-/

namespace MathlibExt.UnitEnds

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- The homogenised value `∑ₖ cₖ aᵏ b^(d−k)` of `p` at `a : b`, with `d = natDegree p`. -/
noncomputable def homEval (p : R[X]) (a b : R) : R :=
  ∑ k ∈ range (p.natDegree + 1), p.coeff k * a ^ k * b ^ (p.natDegree - k)

theorem dvd_homEval_sub_const (p : R[X]) (a b : R) :
    a ∣ homEval p a b - p.coeff 0 * b ^ p.natDegree := by
  unfold homEval
  rw [sum_range_succ', pow_zero, mul_one, Nat.sub_zero, add_sub_cancel_right]
  refine dvd_sum fun k _ => ?_
  exact ⟨p.coeff (k + 1) * a ^ k * b ^ (p.natDegree - (k + 1)), by ring⟩

theorem dvd_homEval_sub_lead (p : R[X]) (a b : R) :
    b ∣ homEval p a b - p.coeff p.natDegree * a ^ p.natDegree := by
  unfold homEval
  rw [sum_range_succ, Nat.sub_self, pow_zero, mul_one, add_sub_cancel_right]
  refine dvd_sum fun k hk => ?_
  have hk' : k < p.natDegree := mem_range.mp hk
  obtain ⟨m, hm⟩ : ∃ m, p.natDegree - k = m + 1 := ⟨p.natDegree - k - 1, by omega⟩
  exact ⟨p.coeff k * a ^ k * b ^ m, by rw [hm, pow_succ]; ring⟩

/-- A homogeneous root `a : b` (coprime) of a polynomial with unit end coefficients has
`a` and `b` units. -/
theorem isUnit_of_homogeneous_root (p : R[X]) (a b : R) (hab : IsCoprime a b)
    (h0 : IsUnit (p.coeff 0)) (hd : IsUnit (p.coeff p.natDegree))
    (hroot : homEval p a b = 0) : IsUnit a ∧ IsUnit b := by
  constructor
  · have h1 := dvd_homEval_sub_const p a b
    rw [hroot, zero_sub, dvd_neg] at h1
    have h2 : a ∣ p.coeff 0 := (hab.pow_right (n := p.natDegree)).dvd_of_dvd_mul_right h1
    exact isUnit_of_dvd_unit h2 h0
  · have h1 := dvd_homEval_sub_lead p a b
    rw [hroot, zero_sub, dvd_neg] at h1
    have h2 : b ∣ p.coeff p.natDegree :=
      (hab.symm.pow_right (n := p.natDegree)).dvd_of_dvd_mul_right h1
    exact isUnit_of_dvd_unit h2 hd

/-- A matrix vanishing above the anti-diagonal, with units on it, has unit determinant. -/
theorem isUnit_det_of_antiTriangular {k : ℕ} (M : Matrix (Fin k) (Fin k) R)
    (hzero : ∀ i j : Fin k, (i : ℕ) + j + 1 < k → M i j = 0)
    (hdiag : ∀ i : Fin k, IsUnit (M i (Fin.rev i))) : IsUnit M.det := by
  set N : Matrix (Fin k) (Fin k) R := M.submatrix id Fin.revPerm with hN
  have htri : N.BlockTriangular OrderDual.toDual := by
    intro i j hij
    have hij' : (i : ℕ) < j := hij
    simp only [hN, Matrix.submatrix_apply, id, Fin.revPerm_apply]
    apply hzero
    simp only [Fin.val_rev]
    omega
  have hdetN : N.det = ∏ i, M i (Fin.rev i) := by
    rw [Matrix.det_of_isLowerTriangular N htri]
    rfl
  have hperm : N.det = (((Equiv.Perm.sign (Fin.revPerm (n := k)) : ℤˣ) : ℤ) : R) * M.det := by
    rw [hN, Matrix.det_permute']
  have hu : IsUnit N.det := by
    rw [hdetN]
    exact IsUnit.prod_univ_iff.mpr hdiag
  rw [hperm] at hu
  exact (IsUnit.mul_iff.mp hu).2

end MathlibExt.UnitEnds

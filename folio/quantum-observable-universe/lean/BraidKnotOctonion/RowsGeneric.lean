import BraidKnotOctonion.RowsBaseChange

/-!
# The polynomials in a matrix, for `q` with invertible quantum integers

`rowsF hs hq ν` is the module `rows ν` of `U_q(𝔰𝔩_{m+1})`, `q = s²`, over a commutative ring in which `q^r − 1` is a unit for all `r > 0` (`rowsQuantum` with its unit
conditions verified). Over a field this says that `q` is not a root of unity.

The hypothesis is needed: the module is defined with the divided powers of all orders, and these have the quantum integers as denominators.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QOU.Mass.QuantumSl2 QuantumWeight QuantumWeight.QWt

universe u

variable {K : Type u} [CommRing K] {m n : ℕ} {s si : K}

/-- `q = s²` as a unit. -/
def sqU (hs : s * si = 1) : Kˣ := ⟨s ^ 2, si ^ 2, by rw [← mul_pow, hs, one_pow], by rw [← mul_pow, mul_comm, hs, one_pow]⟩

theorem sqU_int (hs : s * si = 1) (hq : ∀ r : ℕ, 0 < r → IsUnit ((s ^ 2) ^ r - 1)) (r : ℤ) (hr : r ≠ 0) : IsUnit (qIntZ (A := K) (sqU hs) r) := by
  have key : ∀ n : ℤ, 0 < n → IsUnit (((sqU hs ^ n : Kˣ) : K) - ((sqU hs ^ (-n) : Kˣ) : K)) := fun n hn => by
    lift n to ℕ using hn.le
    have h1 : ((sqU hs ^ (n : ℤ) : Kˣ) : K) - ((sqU hs ^ (-(n : ℤ)) : Kˣ) : K) = ((sqU hs ^ (-(n : ℤ)) : Kˣ) : K) * ((s ^ 2) ^ (2 * n) - 1) := by
      rw [mul_sub, mul_one, show ((s ^ 2) ^ (2 * n) : K) = ((sqU hs ^ (2 * n : ℤ) : Kˣ) : K) by norm_cast, ← Units.val_mul, ← zpow_add]
      congr 3; ring
    rw [h1]
    exact (Units.isUnit _).mul (hq _ (by omega))
  refine isUnit_of_mul_isUnit_right (x := ((sqU hs : Kˣ) : K) - ((sqU hs)⁻¹ : Kˣ)) ?_
  have h2 := sub_mul_qIntZ (sqU hs) r
  rw [h2]
  rcases lt_or_gt_of_ne hr with h | h
  · have := (key (-r) (by omega)).neg
    rwa [neg_neg, neg_sub] at this
  · exact key r h

theorem sq_units (hs : s * si = 1) (hq : ∀ r : ℕ, 0 < r → IsUnit ((s ^ 2) ^ r - 1)) :
    IsUnit (s ^ 2 - si ^ 2) ∧ ∀ r, IsUnit (qintOf (s ^ 2) (si ^ 2) (r + 1)) := by
  have hqq : si ^ 2 * s ^ 2 = 1 := by rw [← mul_pow, mul_comm, hs, one_pow]
  have hne : ∀ r, 0 < r → IsUnit ((s ^ 2) ^ r - (si ^ 2) ^ r) := fun r hr => by
    have h1 : (s ^ 2) ^ r - (si ^ 2) ^ r = (si ^ 2) ^ r * ((s ^ 2) ^ (2 * r) - 1) := by
      rw [mul_sub, mul_one, two_mul, pow_add, ← mul_assoc, ← mul_pow, hqq, one_pow, one_mul]
    rw [h1]
    exact (IsUnit.pow r (IsUnit.of_mul_eq_one (a := _) _ hqq)).mul (hq _ (by omega))
  refine ⟨by have := hne 1 one_pos; rwa [pow_one, pow_one] at this, fun r => isUnit_of_mul_isUnit_left (y := s ^ 2 - si ^ 2) ?_⟩
  rw [qintOf_mul_sub]; exact hne (r + 1) r.succ_pos

/-- **`U_q(𝔰𝔩_{m+1})` on the polynomials with row degrees `ν`**, `q = s²`. -/
noncomputable def rowsF (hs : s * si = 1) (hq : ∀ r : ℕ, 0 < r → IsUnit ((s ^ 2) ^ r - 1)) (ν : Fin (n + 1) → ℕ) :
    QWt (sqU hs) (cartanA m) (fun _ => 1) (Module.End K (rows K m ν)) :=
  rowsQuantum hs (sq_units hs hq).1 (sq_units hs hq).2 (sqU hs) rfl rfl (sqU_int hs hq) ν

theorem lusztigT_rowsF (hs : s * si = 1) (hq : ∀ r : ℕ, 0 < r → IsUnit ((s ^ 2) ^ r - 1)) (ν : Fin (n + 1) → ℕ) (N : ℕ) (j : Fin m) :
    (rowsF hs hq ν).lusztigT N j = rowT s si N ν j := lusztigT_rowsQuantum _ _ _ _ _ _ _ _ _ _

/-- An intertwiner over a ring `R` whose determinant becomes a unit of `K` becomes an invertible intertwiner on `rows K ν`. -/
theorem exists_unit_of_det {R J : Type*} [CommRing R] {φ : R →+* K} (ν : Fin (n + 1) → ℕ)
    {X : Module.End R (rowSet m ν → R)} (hX : IsUnit (φ (LinearMap.det X))) {A B : J → Module.End R (rowSet m ν → R)} (h : ∀ j, X * A j = B j * X) :
    ∃ U : (Module.End K (rows K m ν))ˣ, ∀ j, (U : Module.End K (rows K m ν)) * (coordE K m ν).symm (GenericSolution.mapEnd φ (A j)) =
      (coordE K m ν).symm (GenericSolution.mapEnd φ (B j)) * U := by
  have hu1 : IsUnit (GenericSolution.mapEnd φ X) := (LinearMap.isUnit_iff_isUnit_det _).2 (by
    rw [GenericSolution.det_mapEnd]; exact hX)
  refine ⟨(hu1.map (coordE K m ν).symm).unit, fun j => ?_⟩
  rw [IsUnit.unit_spec, ← map_mul, ← map_mul, ← map_mul, ← map_mul, h j]

/-- The determinant of an invertible operator on `rows ν` in the basis of monomials is a unit. -/
theorem isUnit_det_unit (ν : Fin (n + 1) → ℕ) (U : (Module.End K (rows K m ν))ˣ) : IsUnit (LinearMap.det (coordE K m ν U)) :=
  (LinearMap.isUnit_iff_isUnit_det _).1 (U.isUnit.map (coordE K m ν))

end QOU.SchurWeyl.MatrixFock

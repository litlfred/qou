import BraidKnotOctonion.RowsBaseChange

/-!
# The polynomials in a matrix over a field, for `q` not a root of unity

`rowsF hs hq ν` is the module `rows ν` of `U_q(𝔰𝔩_{m+1})`, `q = s²`, over a field in which `q` is not a root of unity (`rowsQuantum` with its unit conditions verified).

Base ring: a field, because the quantum integers must be units for all `r`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QOU.Mass.QuantumSl2 QuantumWeight QuantumWeight.QWt

universe u

variable {K : Type u} [Field K] {m n : ℕ} {s si : K}

/-- `q = s²` as a unit. -/
def sqU (hs : s * si = 1) : Kˣ := ⟨s ^ 2, si ^ 2, by rw [← mul_pow, hs, one_pow], by rw [← mul_pow, mul_comm, hs, one_pow]⟩

theorem sqU_int (hs : s * si = 1) (hq : ∀ r : ℕ, 0 < r → (s ^ 2) ^ r ≠ 1) (r : ℤ) (hr : r ≠ 0) : IsUnit (qIntZ (A := K) (sqU hs) r) := by
  refine isUnit_iff_ne_zero.2 fun h0 => ?_
  have h1 := sub_mul_qIntZ (sqU hs) r
  rw [h0, mul_zero, zpow_neg, eq_comm, sub_eq_zero] at h1
  have h2 : (sqU hs) ^ r = ((sqU hs) ^ r)⁻¹ := Units.ext h1
  have h3 : (sqU hs) ^ (2 * r) = 1 := by rw [two_mul, zpow_add]; nth_rw 2 [h2]; exact mul_inv_cancel _
  have h4 : (sqU hs) ^ (2 * r).natAbs = 1 := by
    rcases Int.natAbs_eq (2 * r) with e | e
    · rw [e, zpow_natCast] at h3; exact h3
    · rw [e, zpow_neg, zpow_natCast, inv_eq_one] at h3; exact h3
  exact hq (2 * r).natAbs (by omega) (by have := congrArg Units.val h4; rwa [Units.val_pow_eq_pow_val] at this)

theorem sq_units (hs : s * si = 1) (hq : ∀ r : ℕ, 0 < r → (s ^ 2) ^ r ≠ 1) :
    IsUnit (s ^ 2 - si ^ 2) ∧ ∀ r, IsUnit (qintOf (s ^ 2) (si ^ 2) (r + 1)) := by
  have hqq : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hs, one_pow]
  have hne : ∀ r, 0 < r → (s ^ 2) ^ r - (si ^ 2) ^ r ≠ 0 := fun r hr h => hq (2 * r) (by omega) (by
    rw [two_mul, pow_add]; nth_rw 2 [sub_eq_zero.1 h]; rw [← mul_pow, hqq, one_pow])
  refine ⟨isUnit_iff_ne_zero.2 (by have := hne 1 one_pos; rwa [pow_one, pow_one] at this), fun r => isUnit_iff_ne_zero.2 fun h => ?_⟩
  refine hne (r + 1) r.succ_pos ?_
  rw [← qintOf_mul_sub, h, zero_mul]

/-- **`U_q(𝔰𝔩_{m+1})` on the polynomials with row degrees `ν`**, `q = s²` not a root of unity in the field `K`. -/
noncomputable def rowsF (hs : s * si = 1) (hq : ∀ r : ℕ, 0 < r → (s ^ 2) ^ r ≠ 1) (ν : Fin (n + 1) → ℕ) :
    QWt (sqU hs) (cartanA m) (fun _ => 1) (Module.End K (rows K m ν)) :=
  rowsQuantum hs (sq_units hs hq).1 (sq_units hs hq).2 (sqU hs) rfl rfl (sqU_int hs hq) ν

theorem lusztigT_rowsF (hs : s * si = 1) (hq : ∀ r : ℕ, 0 < r → (s ^ 2) ^ r ≠ 1) (ν : Fin (n + 1) → ℕ) (N : ℕ) (j : Fin m) :
    (rowsF hs hq ν).lusztigT N j = rowT s si N ν j := lusztigT_rowsQuantum _ _ _ _ _ _ _ _ _ _

/-- An intertwiner with nonzero determinant over a ring `R ⊂ K` becomes an invertible intertwiner on `rows K ν`. -/
theorem exists_unit_of_det {R J : Type*} [CommRing R] {φ : R →+* K} (hφ : Function.Injective φ) (ν : Fin (n + 1) → ℕ)
    {X : Module.End R (rowSet m ν → R)} (hX : LinearMap.det X ≠ 0) {A B : J → Module.End R (rowSet m ν → R)} (h : ∀ j, X * A j = B j * X) :
    ∃ U : (Module.End K (rows K m ν))ˣ, ∀ j, (U : Module.End K (rows K m ν)) * (coordE K m ν).symm (GenericSolution.mapEnd φ (A j)) =
      (coordE K m ν).symm (GenericSolution.mapEnd φ (B j)) * U := by
  have hu1 : IsUnit (GenericSolution.mapEnd φ X) := (LinearMap.isUnit_iff_isUnit_det _).2 (by
    rw [GenericSolution.det_mapEnd]; exact isUnit_iff_ne_zero.2 fun h => hX (hφ (h.trans (map_zero _).symm)))
  refine ⟨(hu1.map (coordE K m ν).symm).unit, fun j => ?_⟩
  rw [IsUnit.unit_spec, ← map_mul, ← map_mul, ← map_mul, ← map_mul, h j]

/-- The determinant of an invertible operator on `rows ν` in the basis of monomials is not zero. -/
theorem det_unit_ne_zero (ν : Fin (n + 1) → ℕ) (U : (Module.End K (rows K m ν))ˣ) : LinearMap.det (coordE K m ν U) ≠ 0 :=
  ((LinearMap.isUnit_iff_isUnit_det _).1 (U.isUnit.map (coordE K m ν))).ne_zero

end QOU.SchurWeyl.MatrixFock

import HeckeTemperleyLieb.HoefsmitRep
import Mathlib.Tactic.LinearCombination

/-!
# QOU.SchurWeyl — irreducibility of the seminormal representation (SW-5)

The shape-`(2,1)` seminormal representation `seminormalRep21 : H_3(q) →ₐ[R] M_2(R)`
(`HoefsmitRep.lean`) is **irreducible** wherever `q`, `q² + 1` and `q⁴ + q² + 1` are units.  For a
`2`-dimensional representation over a field, irreducibility is exactly the absence of a
`1`-dimensional invariant subspace, i.e. the absence of a **common eigenvector** of the two
generator images `S0`, `S1`.  We prove that directly, over any commutative ring: the two
eigenvalues of `S0 = diag(q, -q⁻¹)` differ by the unit `q + q⁻¹`, and the off-diagonal entries
`c₀₁ = 1` and `c₁₀ = (q⁴+q²+1)/(q²+1)²` of `S1` are units, so `S1` fixes neither axis.

This is the concrete `d_λ = 2` case of SW-5 (bean `qou-jfr8`); the general-`λ`
irreducibility depends on the general seminormal construction (residual bean
`qou-im9l`) and is not proved here.

LaTeX label: `prop:seminormal21-irreducible`
-/

namespace QOU.SchurWeyl

open Matrix

section Irreducible21

variable {R : Type*} [CommRing R] (q qi : R)

/-- **The seminormal `(2,1)` representation is irreducible**, in the strong form that holds over
every commutative ring in which `q`, `q² + 1` and `q⁴ + q² + 1` are units: a common eigenvector
of `S0` and `S1` is zero.  Over a field this says that there is no common invariant line.

The off-diagonal entries of `S1` are units, so each of `v₀`, `v₁` is a multiple of the other.
Hence the eigenvalue of `S0` acts on `v₁` both as `q` and as `-q⁻¹`, and `q + q⁻¹` is a unit. -/
theorem seminormal21_no_common_eigenvector (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    ¬ ∃ v : Fin 2 → R, v ≠ 0 ∧
      (∃ a : R, (S0 q qi).mulVec v = a • v) ∧ (∃ b : R, (S1 q qi).mulVec v = b • v) := by
  rintro ⟨v, hv, ⟨a, ha⟩, ⟨b, hb⟩⟩
  have ha0 := congrFun ha 0
  have ha1 := congrFun ha 1
  have hb0 := congrFun hb 0
  have hb1 := congrFun hb 1
  simp only [S0, S1, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.of_apply,
    Pi.smul_apply, smul_eq_mul, zero_mul, zero_add, add_zero,
    one_mul] at ha0 ha1 hb0 hb1
  have hu := Ring.mul_inverse_cancel _ h2
  generalize Ring.inverse (q ^ 2 + 1) = u at *
  -- `(q² + 1)·v₁ = 0`: replace `v₁` by a multiple of `v₀`, and back.
  have h1 : v 1 = 0 := by
    refine h2.mul_right_eq_zero.mp ?_
    linear_combination q * ((q - a) * hb0 + (b + qi * u) * ha0 - ha1) - v 1 * hq
  have h0 : v 0 = 0 := by
    refine h3.mul_right_eq_zero.mp ?_
    rw [h1] at hb1
    linear_combination (q ^ 2 + 1) ^ 2 * hb1
      - (q ^ 4 + q ^ 2 + 1) * v 0 * ((q ^ 2 + 1) * u + 1) * hu
  exact hv (by ext i; fin_cases i <;> assumption)

end Irreducible21

end QOU.SchurWeyl

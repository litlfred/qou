import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# The two-dimensional block of `H₃(q)`

Ref: [leitner2026] appendix "Mass and binding algorithms"; enumeration probe
`computations/probes/nuclear_operator_dictionary/h3_block_enumeration.py`.

`H₃(q)` has three Wedderburn blocks, `[3]` (`σ ↦ q`), `[1³]` (`σ ↦ −q⁻¹`) and the
two-dimensional `[2,1]`. Over any field with `q ≠ 0` and `q² + 1 ≠ 0` we give the `[2,1]`
block explicitly and prove:

* `sig0_hecke`, `sig1_hecke` — both matrices satisfy `σ² = (q − q⁻¹)σ + 1`;
* `braid` — `σ₀σ₁σ₀ = σ₁σ₀σ₁`;
* `coxeter_cube` — `(σ₀σ₁)³ = 1` on `[2,1]` (its eigenvalues are the primitive cube roots
  of unity, independent of `q`);
* `w0_sq` — the longest element squares to `1` on `[2,1]`, i.e. the full twist acts on
  `[2,1]` by `1` (it is `q⁶` on `[3]` and `q⁻⁶` on `[1³]`);
* `y21_eq`, `y3_eq` — the convention-D weights `q²/(q²+1)²` and `(q⁴+1)/(q²+1)²` equal
  `[2]/[2]³` and `[4]/[2]³`.

No measured value enters.
-/

namespace QOU.Nuclear.H3TwoOneBlock

open Matrix

variable {K : Type*} [Field K]

/-- `σ₀` on `[2,1]`. -/
def sig0 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 0, -q⁻¹]

/-- `σ₁` on `[2,1]`. -/
def sig1 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-1 / (q * (q ^ 2 + 1)), (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2; 1, q ^ 3 / (q ^ 2 + 1)]

theorem sig0_hecke (q : K) (hq : q ≠ 0) :
    sig0 q * sig0 q = (q - q⁻¹) • sig0 q + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig0, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem sig1_hecke (q : K) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    sig1 q * sig1 q = (q - q⁻¹) • sig1 q + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem braid (q : K) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    sig0 q * sig1 q * sig0 q = sig1 q * sig0 q * sig1 q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig0, sig1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem coxeter_cube (q : K) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (sig0 q * sig1 q) * (sig0 q * sig1 q) * (sig0 q * sig1 q) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig0, sig1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem w0_sq (q : K) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (sig0 q * sig1 q * sig0 q) * (sig0 q * sig1 q * sig0 q) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig0, sig1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- `[n]_q` in the symmetric convention, written without division by `q − q⁻¹`. -/
theorem y21_eq (q : K) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    q ^ 2 / (q ^ 2 + 1) ^ 2 = (q + q⁻¹) / (q + q⁻¹) ^ 3 := by
  have e : q + q⁻¹ = (q ^ 2 + 1) / q := by field_simp
  rw [e]
  field_simp

theorem y3_eq (q : K) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 = (q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3) / (q + q⁻¹) ^ 3 := by
  have e : q + q⁻¹ = (q ^ 2 + 1) / q := by field_simp
  have e3 : q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3 = (q ^ 2 + 1) * (q ^ 4 + 1) / q ^ 3 := by
    field_simp; ring
  rw [e, e3]
  field_simp

end QOU.Nuclear.H3TwoOneBlock

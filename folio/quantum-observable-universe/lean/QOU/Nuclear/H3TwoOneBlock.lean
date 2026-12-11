import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Units.Basic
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

variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

/-- `σ₀` on `[2,1]`, for an invertible `q`. -/
def sig0 (q : Kˣ) : Matrix (Fin 2) (Fin 2) K := !![(q : K), 0; 0, -(↑q⁻¹ : K)]

/-- `σ₁` on `[2,1]`; the denominators are `q` and `q² + 1`, both units (`inv = Ring.inverse`). -/
noncomputable def sig1 (q : Kˣ) : Matrix (Fin 2) (Fin 2) K :=
  !![-((↑q⁻¹ : K) * inv ((q : K) ^ 2 + 1)), ((q : K) ^ 4 + (q : K) ^ 2 + 1) * inv ((q : K) ^ 2 + 1) ^ 2;
    1, (q : K) ^ 3 * inv ((q : K) ^ 2 + 1)]

theorem sig0_hecke (q : Kˣ) :
    sig0 q * sig0 q = ((q : K) - ↑q⁻¹) • sig0 q + 1 := by
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig0, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * hq
  · linear_combination (1) * hq

theorem sig1_hecke (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    sig1 q * sig1 q = ((q : K) - ↑q⁻¹) • sig1 q + 1 := by
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ h1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-(q : K)^5*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)^4*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^4*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^3*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^2*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)*(↑q⁻¹ : K) - (↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1) - Ring.inverse ((q : K) ^ 2 + 1)^2 + 1) * hq
      + ((q : K)^2*(↑q⁻¹ : K)^2*((q : K)^2*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)
      + (↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1) + Ring.inverse ((q : K) ^ 2 + 1) + 1)) * hd
  · linear_combination (-Ring.inverse ((q : K) ^ 2 + 1)^2*((q : K)^2 - (q : K) + 1)*((q : K)^2
      + (q : K) + 1)*((q : K)^3*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K)^2*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K) - (↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1) + (↑q⁻¹ : K))) * hq
      + ((q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2*((q : K) - (↑q⁻¹ : K))*((q : K)^2 - (q : K) + 1)*((q : K)^2 + (q : K) + 1)) * hd
  · linear_combination (-(q : K)^3*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)^2*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1) + (q : K)
      + (↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1) - (↑q⁻¹ : K)) * hq
      + ((q : K)*(↑q⁻¹ : K)*((q : K) - (↑q⁻¹ : K))) * hd
  · linear_combination (-(q : K)^6*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)^5*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^4*Ring.inverse ((q : K) ^ 2 + 1)^2 + (q : K)^4*Ring.inverse ((q : K) ^ 2
      + 1) + (q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2 - Ring.inverse ((q : K) ^ 2 + 1)^2
      + 1) * hq + ((q : K)*(↑q⁻¹ : K)*((q : K)^4*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)^2*Ring.inverse ((q : K) ^ 2 + 1) + Ring.inverse ((q : K) ^ 2 + 1) + 1)) * hd

theorem braid (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    sig0 q * sig1 q * sig0 q = sig1 q * sig0 q * sig1 q := by
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ h1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig0, sig1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-Ring.inverse ((q : K) ^ 2
      + 1)*((q : K)^4*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)^2*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1) - (q : K)^2*(↑q⁻¹ : K) - (q : K)
      + (↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1))) * hq
      + ((q : K)^3*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)) * hd
  · linear_combination (-(q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^2*((q : K)^2 - (q : K)
      + 1)*((q : K)^2 + (q : K) + 1)*((q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)
      + Ring.inverse ((q : K) ^ 2 + 1) - 1)) * hq
      + ((q : K)^2*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2*((q : K)^2 - (q : K)
      + 1)*((q : K)^2 + (q : K) + 1)) * hd
  · linear_combination (1 - Ring.inverse ((q : K) ^ 2 + 1)) * hq + ((q : K)*(↑q⁻¹ : K)) * hd
  · linear_combination ((q : K)*Ring.inverse ((q : K) ^ 2
      + 1)*((q : K)^5*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)^4*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)^4*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)^3*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2 + 1) - (q : K)^3*(↑q⁻¹ : K)^3
      + (q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)^2*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1) - (q : K)^2*(↑q⁻¹ : K)^2
      + (q : K)^2*Ring.inverse ((q : K) ^ 2 + 1) + (q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1) + Ring.inverse ((q : K) ^ 2 + 1))) * hq
      + (-(q : K)^5*(↑q⁻¹ : K)^4*Ring.inverse ((q : K) ^ 2 + 1)) * hd

theorem coxeter_cube (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    (sig0 q * sig1 q) * (sig0 q * sig1 q) * (sig0 q * sig1 q) = 1 := by
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ h1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig0, sig1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-2*(q : K)^5*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^3 - 2*(q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^3 - (q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^3 + (q : K)*(↑q⁻¹ : K)
      + Ring.inverse ((q : K) ^ 2 + 1)^3 + 1) * hq
      + ((q : K)^2*(↑q⁻¹ : K)^2*((q : K)^4*Ring.inverse ((q : K) ^ 2 + 1)^2
      + 2*(q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2 + (q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)
      + Ring.inverse ((q : K) ^ 2 + 1)^2 + Ring.inverse ((q : K) ^ 2 + 1) + 1)) * hd
  · linear_combination ((q : K)*Ring.inverse ((q : K) ^ 2
      + 1)^4*((q : K)^5*(↑q⁻¹ : K) - 1)*((q : K)^2 - (q : K) + 1)*((q : K)^2 + (q : K) + 1)) * hq
  · linear_combination (-(q : K)^2*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2*((q : K)^3*(↑q⁻¹ : K) + (q : K)^2 + 1)) * hq
  · linear_combination (-2*(q : K)^8*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^3 - (q : K)^7*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^3 - 3*(q : K)^6*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^3 - 2*(q : K)^5*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^3 - 3*(q : K)^4*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^3 - 2*(q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^3 - (q : K)^2*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^3
      + (q : K)^2*(↑q⁻¹ : K)^2 - (q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^3
      + (q : K)*(↑q⁻¹ : K) + 1) * hq
      + ((q : K)^3*(↑q⁻¹ : K)^3*((q : K)^4*Ring.inverse ((q : K) ^ 2 + 1)^2
      + 2*(q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2 + (q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)
      + Ring.inverse ((q : K) ^ 2 + 1)^2 + Ring.inverse ((q : K) ^ 2 + 1) + 1)) * hd

theorem w0_sq (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    (sig0 q * sig1 q * sig0 q) * (sig0 q * sig1 q * sig0 q) = 1 := by
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ h1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig0, sig1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-((q : K)*Ring.inverse ((q : K) ^ 2
      + 1) - 1)*((q : K)*Ring.inverse ((q : K) ^ 2 + 1) + 1)) * hq
      + ((q : K)*(↑q⁻¹ : K)*((q : K)^2*Ring.inverse ((q : K) ^ 2 + 1) + Ring.inverse ((q : K) ^ 2
      + 1) + 1)) * hd
  · linear_combination (-(q : K)^2*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^3*((q : K)*(↑q⁻¹ : K) + 1)*((q : K)^2 - (q : K) + 1)*((q : K)^2 + (q : K) + 1)) * hq
  · linear_combination (-(q : K)*Ring.inverse ((q : K) ^ 2 + 1)*((q : K)*(↑q⁻¹ : K) + 1)) * hq
  · linear_combination (-(q : K)^7*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^6*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^5*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^5*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^4*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^3*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)^3*(↑q⁻¹ : K)^3 - (q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2 - (q : K)^2*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)^2*(↑q⁻¹ : K)^2 - (q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)*(↑q⁻¹ : K) + 1) * hq
      + ((q : K)^4*(↑q⁻¹ : K)^4*((q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)
      + Ring.inverse ((q : K) ^ 2 + 1) + 1)) * hd

/-- `[n]_q` in the symmetric convention, written without division by `q − q⁻¹`. -/
theorem y21_eq (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    (q : K) ^ 2 * inv ((q : K) ^ 2 + 1) ^ 2 = ((q : K) + ↑q⁻¹) * inv (((q : K) + ↑q⁻¹) ^ 3) := by
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ h1
  have hs : IsUnit ((q : K) + ↑q⁻¹) := by
    have : (q : K) + ↑q⁻¹ = ↑q⁻¹ * ((q : K) ^ 2 + 1) := by linear_combination (-(q : K)) * hq
    rw [this]; exact q⁻¹.isUnit.mul h1
  have h3 := Ring.mul_inverse_cancel _ (hs.pow 3)
  · linear_combination (2*(q : K)^4*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + 3*(q : K)^3*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + (q : K)^2*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3) + (q : K)^2*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3) - (q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3) + (↑q⁻¹ : K)*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3)) * hq + ((q : K)*(↑q⁻¹ : K)*((q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)
      + Ring.inverse ((q : K) ^ 2 + 1) + 1)*((q : K)^5*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + 3*(q : K)^4*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + 3*(q : K)^3*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)^2*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) - (q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2 + (q : K)*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + (↑q⁻¹ : K)*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3))) * hd
      + (-(q : K)^3*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^4*((q : K)^2 + 1)^2) * h3

theorem y3_eq (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    ((q : K) ^ 4 + 1) * inv ((q : K) ^ 2 + 1) ^ 2 =
      ((q : K) ^ 3 + q + ↑q⁻¹ + (↑q⁻¹ : K) ^ 3) * inv (((q : K) + ↑q⁻¹) ^ 3) := by
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ h1
  have hs : IsUnit ((q : K) + ↑q⁻¹) := by
    have : (q : K) + ↑q⁻¹ = ↑q⁻¹ * ((q : K) ^ 2 + 1) := by linear_combination (-(q : K)) * hq
    rw [this]; exact q⁻¹.isUnit.mul h1
  have h3 := Ring.mul_inverse_cancel _ (hs.pow 3)
  · linear_combination (3*(q : K)^8*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + 3*(q : K)^7*(↑q⁻¹ : K)^4*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + 2*(q : K)^6*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) - (q : K)^6*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)^5*(↑q⁻¹ : K)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) - (q : K)^5*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2
      + 1)^2 - 2*(q : K)^4*(↑q⁻¹ : K)^5*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + (q : K)^4*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3) + (q : K)^4*(↑q⁻¹ : K)*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) - (q : K)^4*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)^3*(↑q⁻¹ : K)^4*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + (q : K)^3*(↑q⁻¹ : K)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)^3*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)^2*(↑q⁻¹ : K)^5*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)^2*(↑q⁻¹ : K)^3*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) - (q : K)^2*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)^2*(↑q⁻¹ : K)*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)*(↑q⁻¹ : K)^4*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)*(↑q⁻¹ : K)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) - (q : K)*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3) + (↑q⁻¹ : K)^3*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + (↑q⁻¹ : K)*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3) - Ring.inverse ((q : K) ^ 2
      + 1)^2) * hq + ((q : K)^3*(↑q⁻¹ : K)^3*((q : K)^2*Ring.inverse ((q : K) ^ 2 + 1)
      + Ring.inverse ((q : K) ^ 2 + 1) + 1)*((q : K)^7*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + 3*(q : K)^6*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + 3*(q : K)^5*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)^4*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) - (q : K)^4*Ring.inverse ((q : K) ^ 2 + 1)^2
      + (q : K)^3*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (q : K)^3*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + 3*(q : K)^2*(↑q⁻¹ : K)*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) + 3*(q : K)*(↑q⁻¹ : K)^2*Ring.inverse ((q : K) ^ 2
      + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3) + (q : K)*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2 + 1)^2*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3)
      + (↑q⁻¹ : K)^3*Ring.inverse (((q : K) + ↑q⁻¹) ^ 3) + (↑q⁻¹ : K)*Ring.inverse (((q : K)
      + ↑q⁻¹) ^ 3) - Ring.inverse ((q : K) ^ 2 + 1)^2)) * hd
      + (-(q : K)^3*(↑q⁻¹ : K)^3*Ring.inverse ((q : K) ^ 2 + 1)^4*((q : K)^2 + 1)^2*((q : K)^4
      + 1)) * h3

end QOU.Nuclear.H3TwoOneBlock

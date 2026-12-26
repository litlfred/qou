import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# Nucleon weight-space trace of β_Bor (prereg Addendum 14, algebraic core)

`V = ⟨u, d⟩` with `u` of weight `+1`, `d` of weight `−1`. The Hecke-normalised `Ř` is
`uu ↦ q uu`, `dd ↦ q dd`, `ud ↦ du`, `du ↦ ud + h du`. On `V^{⊗3}` the weight space `m = +1` has
basis `(uud, udu, duu)` and `m = −1` has basis `(ddu, dud, udd)`.

* `hecke_plus0`, `hecke_plus1`, `hecke_minus0`, `hecke_minus1`: `σ² = hσ + 1` when `q² = hq + 1`.
* `braid_plus`, `braid_minus`: `σ₀σ₁σ₀ = σ₁σ₀σ₁` on both spaces.
* `trace_plus_eq_minus`: `tr_{M_{+1}}(β_Bor) = tr_{M_{−1}}(β_Bor)`.
* `trace_plus_closed`: closed form `−(q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1)/q⁶` at `h = q − q⁻¹`.
* `np_ratio_eq_inv_sq`: ring-valued nucleon ratio `(q⁻¹ · T)/(q · T) = q⁻²` (`qou-dk7p`).
  The archimedean `Real.log` specialization
  `energy` / `np_eq_cell` lives in `QOU/Transcendental/Nuclear/WeightSpaceNucleonReal.lean`.
-/

namespace QOU.QBeta.WeightSpaceNucleon

open Matrix

section Generic

variable {R : Type*} [Field R]

/-- `σ₀` on `M_{+1}`, basis `(uud, udu, duu)`. -/
def sPlus0 (q h : R) : Matrix (Fin 3) (Fin 3) R := !![q, 0, 0; 0, 0, 1; 0, 1, h]
/-- `σ₁` on `M_{+1}`. -/
def sPlus1 (q h : R) : Matrix (Fin 3) (Fin 3) R := !![0, 1, 0; 1, h, 0; 0, 0, q]
/-- `σ₀` on `M_{−1}`, basis `(ddu, dud, udd)`. -/
def sMinus0 (q h : R) : Matrix (Fin 3) (Fin 3) R := !![q, 0, 0; 0, h, 1; 0, 1, 0]
/-- `σ₁` on `M_{−1}`. -/
def sMinus1 (q h : R) : Matrix (Fin 3) (Fin 3) R := !![h, 1, 0; 1, 0, 0; 0, 0, q]

/-- `σ₀ σ₁⁻¹` with `σ₁⁻¹ = σ₁ − h`, on `M_{+1}`, multiplied out. -/
def stepPlus (q h : R) : Matrix (Fin 3) (Fin 3) R := !![-(h * q), q, 0; 0, 0, q - h; 1, 0, h * q - h ^ 2]
/-- `σ₀ σ₁⁻¹` on `M_{−1}`, multiplied out. -/
def stepMinus (q h : R) : Matrix (Fin 3) (Fin 3) R := !![0, q, 0; h, -(h ^ 2), q - h; 1, -h, 0]

theorem stepPlus_eq (q h : R) :
    sPlus0 q h * (sPlus1 q h - h • (1 : Matrix (Fin 3) (Fin 3) R)) = stepPlus q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sPlus0, sPlus1, stepPlus, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] <;> ring

theorem stepMinus_eq (q h : R) :
    sMinus0 q h * (sMinus1 q h - h • (1 : Matrix (Fin 3) (Fin 3) R)) = stepMinus q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sMinus0, sMinus1, stepMinus, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] <;>
    ring

theorem hecke_plus0 (q h : R) (hH : q ^ 2 = h * q + 1) :
    sPlus0 q h * sPlus0 q h = h • sPlus0 q h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sPlus0, Matrix.mul_apply, Fin.sum_univ_three] <;>
    first | ring1 | linear_combination hH | linear_combination (-1 : R) * hH

theorem hecke_plus1 (q h : R) (hH : q ^ 2 = h * q + 1) :
    sPlus1 q h * sPlus1 q h = h • sPlus1 q h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sPlus1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    first | ring1 | linear_combination hH | linear_combination (-1 : R) * hH

theorem hecke_minus0 (q h : R) (hH : q ^ 2 = h * q + 1) :
    sMinus0 q h * sMinus0 q h = h • sMinus0 q h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sMinus0, Matrix.mul_apply, Fin.sum_univ_three] <;>
    first | ring1 | linear_combination hH | linear_combination (-1 : R) * hH

theorem hecke_minus1 (q h : R) (hH : q ^ 2 = h * q + 1) :
    sMinus1 q h * sMinus1 q h = h • sMinus1 q h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sMinus1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    first | ring1 | linear_combination hH | linear_combination (-1 : R) * hH

/-- Braid relation on `M_{+1}`, given `q² = hq + 1`. -/
theorem braid_plus (q h : R) (hH : q ^ 2 = h * q + 1) :
    sPlus0 q h * sPlus1 q h * sPlus0 q h = sPlus1 q h * sPlus0 q h * sPlus1 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sPlus0, sPlus1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    first | ring1 | linear_combination h * hH | linear_combination (-h) * hH

/-- Braid relation on `M_{−1}`, given `q² = hq + 1`. -/
theorem braid_minus (q h : R) (hH : q ^ 2 = h * q + 1) :
    sMinus0 q h * sMinus1 q h * sMinus0 q h = sMinus1 q h * sMinus0 q h * sMinus1 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sMinus0, sMinus1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    first | ring1 | linear_combination h * hH | linear_combination (-h) * hH

/-- The trace of β_Bor = (σ₀σ₁⁻¹)³ is the same on the weight spaces `m = ±1`. -/
theorem trace_plus_eq_minus (q h : R) (hH : q ^ 2 = h * q + 1) :
    trace ((sPlus0 q h * (sPlus1 q h - h • (1 : Matrix (Fin 3) (Fin 3) R))) ^ 3)
      = trace ((sMinus0 q h * (sMinus1 q h - h • (1 : Matrix (Fin 3) (Fin 3) R))) ^ 3) := by
  rw [stepPlus_eq, stepMinus_eq, pow_three, pow_three]
  simp only [stepPlus, stepMinus, Matrix.mul_fin_three, Matrix.trace_fin_three,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_cons,
    Matrix.head_fin_const, Matrix.tail_cons]
  linear_combination (-3 * h ^ 4) * hH

/-- Closed form of that trace when `h = q − q⁻¹`. -/
theorem trace_plus_closed (q : R) (hq : q ≠ 0) :
    trace ((sPlus0 q (q - q⁻¹) * (sPlus1 q (q - q⁻¹)
        - (q - q⁻¹) • (1 : Matrix (Fin 3) (Fin 3) R))) ^ 3)
      = -(q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) / q ^ 6 := by
  rw [stepPlus_eq, pow_three]
  simp only [stepPlus, Matrix.mul_fin_three, Matrix.trace_fin_three,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_cons,
    Matrix.head_fin_const, Matrix.tail_cons]
  all_goals try simp only [QStep.stepTwo]
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination (q*(q^10*q⁻¹^5 + q^9*q⁻¹^4 - 3*q^8*q⁻¹^5 + q^8*q⁻¹^3 - 3*q^7*q⁻¹^4
      + q^7*q⁻¹^2 + 3*q^6*q⁻¹^5 - 3*q^6*q⁻¹^3 + q^6*q⁻¹ + 3*q^5*q⁻¹^4 - 3*q^5*q⁻¹^2
      + q^5 - 5*q^4*q⁻¹^5 + 3*q^4*q⁻¹^3 - 3*q^4*q⁻¹ - 5*q^3*q⁻¹^4 + 3*q^3*q⁻¹^2
      + 3*q^2*q⁻¹^5 - 5*q^2*q⁻¹^3 + 3*q*q⁻¹^4 - 3*q*q⁻¹^2 - 3*q⁻¹^5 - 3*q⁻¹)) * eq0

/-- Ring-valued nucleon weight ratio `(q⁻¹ · T) / (q · T) = q⁻²`: `T` cancels algebraically. -/
theorem np_ratio_eq_inv_sq (q T : R) (hq : q ≠ 0) (hT : T ≠ 0) :
    (q⁻¹ * T) / (q * T) = (q ^ 2)⁻¹ := by
  all_goals try simp only [QStep.stepTwo]
  all_goals try have eq0 := mul_inv_cancel₀ hq
  all_goals try have eq2 := mul_inv_cancel₀ hq2
  all_goals try have eqs := mul_inv_cancel₀ hs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
  all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
  all_goals try subst hST
  · linear_combination (q^2*q⁻¹^4) * (mul_inv_cancel₀ hT) + (-q⁻¹^2*(q*q⁻¹ + 1)*(T*T⁻¹ - 1)) * eq0

end Generic

end QOU.QBeta.WeightSpaceNucleon

import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import HeckeTemperleyLieb.SeminormalV21Trace
import QOU.Core.QStep

/-!
# Algebraic `M_β` Transfer-Matrix Determinants & `V_(2,1)` Seminormal Diagonal Split

Bean `qou-pdix` (child of `qou-cds1`). Generic `[Field K]` core of `QOU.QBeta.MBetaV21`:

* The four transfer matrices `T_pp`, `T_nn`, `T_mix`, `Delta_beta`, their Hecke relations,
  `Delta_beta_eq_scalar`, `Delta_beta_central`, and their exact determinants (`-1`, `-1`,
  `-(1 + h²/4)`, `h²/4`).
* `zD_eq_seminormal_d1` and `zD_add_d2_eq_h`: `z_D = q³/(q² + 1)` equals the seminormal `σ₂`
  diagonal entry `d₁`, splitting `h` across `d₁ + d₂ = h`.
* `sigma2inv`, `det_sigma1_mul_sigma2inv`, `trace_sigma1_mul_sigma2inv = -1 - h²`, and classical
  `q = 1` limits.

The trigonometric `2 * Real.cos α` unit-circle pair predicate (`UnitCirclePair`,
`unitCirclePair_discriminant`, `not_unitCirclePair_*`, `zC_ne_seminormal_d1_at_four`) lives in
`QOU.Transcendental.Nuclear.MBetaV21SpectrumReal` (`epic qou-dk7p`).
-/

set_option autoImplicit false

namespace QOU.QBeta.MBetaV21

open Matrix

/-! ## §1 The four transfer matrices, over a generic field -/

variable {K : Type*} [Field K]

/-- Hecke differential `h(q) = q − q⁻¹`. -/
def hq (q : K) : K := QStep.stepTwo q q⁻¹
/-- The crossing transfer matrix `T(c,d) = !![c·h + d, c; c, d]` of
`prop:beta-decay-transfer-matrix`. -/
def betaT (q c d : K) : Matrix (Fin 2) (Fin 2) K := !![c * hq q + d, c; c, d]

/-- `T_pp = T(1, 0)`; represents `σ`. -/
def T_pp (q : K) : Matrix (Fin 2) (Fin 2) K := betaT q 1 0

/-- `T_nn = T(1, −h)`; represents `σ⁻¹`. -/
def T_nn (q : K) : Matrix (Fin 2) (Fin 2) K := betaT q 1 (-hq q)

/-- `T_mix = T(1, −h/2) = ½(σ + σ⁻¹)`. -/
def T_mix (q : K) : Matrix (Fin 2) (Fin 2) K := betaT q 1 (-hq q / 2)

/-- The universal beta decay matrix `Δ_β := T_mix − T_nn`. -/
def Delta_beta (q : K) : Matrix (Fin 2) (Fin 2) K := T_mix q - T_nn q

theorem T_pp_hecke (q : K) :
    T_pp q * T_pp q = hq q • T_pp q + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [T_pp, betaT, Matrix.mul_apply, Fin.sum_univ_two]

theorem T_pp_mul_T_nn (q : K) : T_pp q * T_nn q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [T_pp, T_nn, betaT, Matrix.mul_apply, Fin.sum_univ_two]

theorem T_mix_midpoint (h2 : (2 : K) ≠ 0) (q : K) :
    (2 : K) • T_mix q = T_pp q + T_nn q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [T_pp, T_nn, T_mix, betaT]
  all_goals try simp only [QStep.stepTwo]
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination (-(hq q)) * (mul_inv_cancel₀ h2)
  · ring
  · ring
  · linear_combination (-(hq q)) * (mul_inv_cancel₀ h2)

theorem Delta_beta_eq_scalar (h2 : (2 : K) ≠ 0) (q : K) :
    Delta_beta q = !![hq q / 2, 0; 0, hq q / 2] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Delta_beta, T_mix, T_nn, betaT]
  all_goals try simp only [QStep.stepTwo]
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination (-(hq q)) * (mul_inv_cancel₀ h2)
  · linear_combination (-(hq q)) * (mul_inv_cancel₀ h2)

theorem Delta_beta_universal (h2 : (2 : K) ≠ 0) (q : K) :
    T_mix q - T_nn q = T_pp q - T_mix q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [T_pp, T_nn, T_mix, betaT]
  all_goals try simp only [QStep.stepTwo]
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination (-(hq q)) * (mul_inv_cancel₀ h2)
  · linear_combination (-(hq q)) * (mul_inv_cancel₀ h2)

/-! ## §2 The determinants — no hypothesis on `q`, over any field -/

theorem det_T_pp (q : K) : (T_pp q).det = -1 := by
  simp [T_pp, betaT, Matrix.det_fin_two_of]

theorem det_T_nn (q : K) : (T_nn q).det = -1 := by
  simp [T_nn, betaT, Matrix.det_fin_two_of]

theorem det_T_mix (h2 : (2 : K) ≠ 0) (q : K) : (T_mix q).det = -(1 + hq q ^ 2 / 4) := by
  have h4 : (4 : K) ≠ 0 := by
    have e : (4 : K) = 2 * 2 := by norm_num
    rw [e]; exact mul_ne_zero h2 h2
  simp only [T_mix, betaT, Matrix.det_fin_two_of]
  all_goals try simp only [QStep.stepTwo]
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination ((hq q)^2*(8*2⁻¹^3*4⁻¹ - 2*2⁻¹^3 - 4*2⁻¹^2*4⁻¹ + 2⁻¹^2 - 2*2⁻¹*4⁻¹
      + 2⁻¹ - 4⁻¹)) * (mul_inv_cancel₀ h2) + (-4*(hq q)^2*2⁻¹^3*(2⁻¹ - 1)) * (mul_inv_cancel₀ h4)

theorem det_Delta_beta (h2 : (2 : K) ≠ 0) (q : K) : (Delta_beta q).det = hq q ^ 2 / 4 := by
  have h4 : (4 : K) ≠ 0 := by
    have e : (4 : K) = 2 * 2 := by norm_num
    rw [e]; exact mul_ne_zero h2 h2
  rw [Delta_beta_eq_scalar h2]
  simp only [Matrix.det_fin_two_of]
  all_goals try simp only [QStep.stepTwo]
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  · linear_combination ((hq q)^2*(2*2⁻¹ + 1)*(4*2⁻¹^2*4⁻¹ - 2⁻¹^2 + 4⁻¹)) * (mul_inv_cancel₀ h2)
      + (-4*(hq q)^2*2⁻¹^4) * (mul_inv_cancel₀ h4)

theorem Delta_beta_central (h2 : (2 : K) ≠ 0) (q : K) (M : Matrix (Fin 2) (Fin 2) K) :
    Delta_beta q * M = M * Delta_beta q := by
  rw [Delta_beta_eq_scalar h2]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-! ## §3 Convention-D seminormal diagonal identity & `σ₁ σ₂⁻¹` character -/

/-- Convention-D Markov parameter `z_D = q³/(q²+1)`. -/
def zD (q : K) : K := q ^ 3 / (q ^ 2 + 1)

theorem zD_eq_seminormal_d1 (q : K) : zD q = Seminormal.d1 q := by
  rw [zD, Seminormal.d1, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem zD_add_d2_eq_h {q : ℝ} (hq0 : 0 < q) : zD q + Seminormal.d2 q = hq q := by
  have h := Seminormal.d1_add_d2 (ne_of_gt hq0).isUnit (by positivity : (q ^ 2 + 1 : ℝ) ≠ 0).isUnit
  rw [Ring.inverse_eq_inv'] at h
  rw [zD_eq_seminormal_d1, hq]
  exact h

/-- Algebraic `q = 4` non-coincidence (`2 / (4 + 1) ≠ 64 / 17`) without `Real.sqrt`. -/
theorem zC_at_four_ne_seminormal_d1 :
    (2 : ℝ) / (4 + 1) ≠ Seminormal.d1 (4 : ℝ) := by
  rw [Seminormal.d1, Ring.inverse_eq_inv']
  norm_num

/-- Explicit inverse of `σ₂` parameterised by any coupling root `b : K`. -/
noncomputable def sigma2inv (q b : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-Seminormal.d1 q, b;
     b, -Seminormal.d2 q]

theorem sigma2_mul_sigma2inv {q b : K} (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hb : Seminormal.HoefsmitCouplingSq q b) :
    Seminormal.sigma2 q b * sigma2inv q b = 1 := by
  have hb' : b * b = Seminormal.d1 q * Seminormal.d2 q + 1 := by
    rw [← sq]; exact Seminormal.bCoupling_sq hq0.isUnit hq2.isUnit hb
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Seminormal.sigma2, sigma2inv, Matrix.mul_apply, Fin.sum_univ_two, hb'] <;>
    ring

theorem det_sigma1_mul_sigma2inv {q b : K} (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hb : Seminormal.HoefsmitCouplingSq q b) :
    (Seminormal.sigma1 q * sigma2inv q b).det = 1 := by
  have hb' : b * b = Seminormal.d1 q * Seminormal.d2 q + 1 := by
    rw [← sq]; exact Seminormal.bCoupling_sq hq0.isUnit hq2.isUnit hb
  rw [Matrix.det_mul, Seminormal.det_sigma1 hq0.isUnit]
  simp only [sigma2inv, Matrix.det_fin_two_of]
  linear_combination hb'

theorem sigma1_mul_sigma2inv_eq (q b : K) :
    Seminormal.sigma1 q * sigma2inv q b
      = !![q * -Seminormal.d1 q, q * b;
           -q⁻¹ * b, -q⁻¹ * -Seminormal.d2 q] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Seminormal.sigma1, sigma2inv, Ring.inverse_eq_inv', Matrix.mul_apply, Fin.sum_univ_two]

theorem trace_sigma1_mul_sigma2inv {q : K} (b : K) (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    (Seminormal.sigma1 q * sigma2inv q b).trace = -1 - hq q ^ 2 := by
  rw [sigma1_mul_sigma2inv_eq, Matrix.trace_fin_two_of,
    Seminormal.d1, Seminormal.d2, hq]
  simp only [Ring.inverse_eq_inv']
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
  · linear_combination (q^5*T*q⁻¹ + q^4*T - q^3*q⁻¹ - q^2 + q*q⁻¹ - 1) * (mul_inv_cancel₀ hq0)
      + (-q⁻¹^2*(q^4 - q^2 + 1)) * eq2

theorem hq_one_eq_zero : hq (1 : ℝ) = 0 := by simp [hq]

theorem trace_sigma1_mul_sigma2inv_at_one :
    (-1 : ℝ) - hq (1 : ℝ) ^ 2 = -1 := by rw [hq_one_eq_zero]; ring

theorem ladder_phase_vanishes_at_one (z : ℝ) :
    (z - 1) * hq (1 : ℝ) / 2 = 0 := by rw [hq_one_eq_zero]; ring

end QOU.QBeta.MBetaV21

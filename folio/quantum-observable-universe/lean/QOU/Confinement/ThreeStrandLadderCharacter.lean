/-
  The two-dimensional block character of the torus-link ladder on three strands.

  In the standard (2,1) module of the Hecke algebra `H₃(q)`, written as the Temperley–Lieb
  module `E₁ = !![d, 1; 0, 0]`, `E₂ = !![0, 0; 1, d]` with `d = q + q⁻¹` and `σᵢ = q − Eᵢ`
  (convention `(σ − q)(σ + q⁻¹) = 0`, AGENTS.md §7a), this file proves for every `k`

      (q + q⁻¹) · tr(σ₀^{2k} σ₁) = q^{2−2k} − q^{2k−2},

  i.e. `χ_(2,1)(σ₀^{2k}σ₁) = −(q^{2k−2} − q^{2−2k})/(q + q⁻¹)`, together with
  `tr(σ₀^{2k}) = q^{2k} + q^{−2k}`.  Over any commutative ring with `q` a unit (§7c).

  Pure algebra; no numerical value of `q` enters.  Computed first in
  `/mnt/project-files/lepton-ratio-2026-11-29/characters/` (thread "Prove the bond rule for any
  number of particles", for the mass-gaps thread).
  Ref: [leitner2026] thread "Prove the bond rule for any number of particles".
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.RingTheory.Ideal.Nonunits
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

namespace QOU.Confinement.ThreeStrandLadderCharacter

open Matrix

variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

/-- `σ₀ = q − E₁` on the (2,1) module. -/
noncomputable def s0 (q : K) : Matrix (Fin 2) (Fin 2) K := !![-(inv q), -1; 0, q]

/-- `σ₁ = q − E₂` on the (2,1) module. -/
noncomputable def s1 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; -1, -(inv q)]

/-- `σ₀ = q·1 − E₁` with `E₁ = !![q + q⁻¹, 1; 0, 0]`. -/
theorem s0_eq (q : K) :
    s0 q = q • (1 : Matrix (Fin 2) (Fin 2) K) - !![q + (inv q), 1; 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s0]

/-- `σ₁ = q·1 − E₂` with `E₂ = !![0, 0; 1, q + q⁻¹]`. -/
theorem s1_eq (q : K) :
    s1 q = q • (1 : Matrix (Fin 2) (Fin 2) K) - !![0, 0; 1, q + (inv q)] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s1]

/-- The Hecke quadratic relation `σ₀² = (q − q⁻¹)σ₀ + 1`. -/
theorem s0_sq (q : K) (hq : IsUnit q) : s0 q * s0 q = (q - (inv q)) • s0 q + 1 := by
  have e := Ring.mul_inverse_cancel _ hq
  ext i j; fin_cases i <;> fin_cases j <;> simp [s0, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

/-- The Hecke quadratic relation `σ₁² = (q − q⁻¹)σ₁ + 1`. -/
theorem s1_sq (q : K) (hq : IsUnit q) : s1 q * s1 q = (q - (inv q)) • s1 q + 1 := by
  have e := Ring.mul_inverse_cancel _ hq
  ext i j; fin_cases i <;> fin_cases j <;> simp [s1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

/-- The braid relation `σ₀σ₁σ₀ = σ₁σ₀σ₁`. -/
theorem braid (q : K) (hq : IsUnit q) : s0 q * s1 q * s0 q = s1 q * s0 q * s1 q := by
  have e := Ring.mul_inverse_cancel _ hq
  ext i j; fin_cases i <;> fin_cases j <;> simp [s0, s1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (q + Ring.inverse q) * e
  · linear_combination (1) * e
  · linear_combination (-1) * e
  · linear_combination (-q - Ring.inverse q) * e

/-- The off-diagonal entry of `σ₀ⁿ`. -/
noncomputable def off (q : K) : ℕ → K
  | 0 => 0
  | n + 1 => -(-(inv q)) ^ n + off q n * q

theorem s0_pow (q : K) (n : ℕ) : s0 q ^ n = !![(-(inv q)) ^ n, off q n; 0, q ^ n] := by
  induction n with
  | zero => ext i j; fin_cases i <;> fin_cases j <;> simp [off]
  | succ n ih =>
      rw [pow_succ, ih]
      ext i j; fin_cases i <;> fin_cases j <;> simp [s0, off, pow_succ]

/-- Closed form: `(q + q⁻¹)·off n = (−q⁻¹)ⁿ − qⁿ`. -/
theorem off_closed (q : K) (hq : IsUnit q) (n : ℕ) :
    (q + (inv q)) * off q n = (-(inv q)) ^ n - q ^ n := by
  induction n with
  | zero => simp [off]
  | succ n ih =>
      calc (q + (inv q)) * off q (n + 1)
          = -(q + (inv q)) * (-(inv q)) ^ n + ((q + (inv q)) * off q n) * q := by simp [off]; ring
        _ = -(q + (inv q)) * (-(inv q)) ^ n + ((-(inv q)) ^ n - q ^ n) * q := by rw [ih]
        _ = (-(inv q)) ^ (n + 1) - q ^ (n + 1) := by
            rw [pow_succ, pow_succ]; ring

/-- `tr(σ₀ⁿ σ₁) = (−q⁻¹)ⁿ q − off n − qⁿ q⁻¹`. -/
theorem trace_s0_pow_mul_s1 (q : K) (n : ℕ) :
    trace (s0 q ^ n * s1 q) = (-(inv q)) ^ n * q - off q n - q ^ n * (inv q) := by
  rw [s0_pow]; simp [s1, trace, Fin.sum_univ_two]; ring

/-- **The ladder character.** `(q + q⁻¹)·χ_(2,1)(σ₀^{2k}σ₁) = q^{2−2k} − q^{2k−2}`, written with
`q⁻¹` powers: `q⁻¹^{2k}·q² − q^{2k}·q⁻¹²`. -/
theorem ladder_character (q : K) (hq : IsUnit q) (k : ℕ) :
    (q + (inv q)) * trace (s0 q ^ (2 * k) * s1 q) = (inv q) ^ (2 * k) * q ^ 2 - q ^ (2 * k) * (inv q) ^ 2 := by
  have h1 : q * (inv q) = 1 := Ring.mul_inverse_cancel _ hq
  have hev : (-(inv q)) ^ (2 * k) = (inv q) ^ (2 * k) := by rw [pow_mul, pow_mul, neg_sq]
  rw [trace_s0_pow_mul_s1, mul_sub, mul_sub, off_closed q hq, hev]
  linear_combination ((inv q) ^ (2 * k) - q ^ (2 * k)) * h1

/-- `tr(σ₀ⁿ) = (−q⁻¹)ⁿ + qⁿ`; for `n = 2k` this is `q^{2k} + q^{−2k}`. -/
theorem trace_s0_pow (q : K) (n : ℕ) : trace (s0 q ^ n) = (-(inv q)) ^ n + q ^ n := by
  rw [s0_pow]; simp [trace, Fin.sum_univ_two]

theorem trace_s0_pow_even (q : K) (k : ℕ) :
    trace (s0 q ^ (2 * k)) = (inv q) ^ (2 * k) + q ^ (2 * k) := by
  rw [trace_s0_pow, pow_mul, pow_mul, neg_sq, ← pow_mul]

end QOU.Confinement.ThreeStrandLadderCharacter

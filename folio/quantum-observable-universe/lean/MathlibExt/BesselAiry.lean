/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Algebraic Airy Maclaurin Recurrences & Ordered-Field Factorial Bounds (`MathlibExt.BesselAiry`)

Pure algebraic and strict-ordered-field layer of the Airy ODE `y'' = x y` (`0` `ℝ`/`ℂ` imports,
generic `[Field K]` and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` throughout):

* `airyACoeff`, `airyBCoeff`: rational Maclaurin coefficients `a_k, b_k ∈ K` of the even and odd
  fundamental solutions `f_N(x) = ∑_{k < N} a_k x^{3k}` and `g_N(x) = ∑_{k < N} b_k x^{3k+1}` over
  any field `K`.
* `airyACoeff_step_cleared`, `airyBCoeff_step_cleared`: exact cleared ODE recurrence laws
  `(3k + 2)(3k + 3) a_{k+1} = a_k` and `(3k + 3)(3k + 4) b_{k+1} = b_k` over `[Field K] [CharZero K]`.
* `airyACoeff_nonneg_le`, `airyBCoeff_nonneg_le`: `0 ≤ a_k ≤ 1 / k!` and `0 ≤ b_k ≤ 1 / k!` over
  any strict ordered field `K`.

The real `Gamma`-normalised `tsum` power series `besselJ` and `airyAi` live behind the
transcendental boundary in `QOU/Transcendental/MathlibExt/BesselAiryReal.lean`.

TODO upstream: `Mathlib.Analysis.SpecialFunctions.Airy` — rational Maclaurin coefficients of `y'' = x y`.

-- Ref: [johansson2001] K. Johansson, Ann. Probab. 29 (2001) 1–35, Lemma 3.9 (Bessel/Airy power-series bounds).
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Finset
open scoped Nat

/-- Coefficients `a_k ∈ K` of the even Airy Maclaurin series `∑ a_k x^{3k}` over any field `K`. -/
def airyACoeff {K : Type*} [Field K] : ℕ → K
  | 0 => 1
  | k + 1 => airyACoeff k / (((3 * k + 2 : ℕ) : K) * ((3 * k + 3 : ℕ) : K))

/-- Coefficients `b_k ∈ K` of the odd Airy Maclaurin series `∑ b_k x^{3k+1}` over any field `K`. -/
def airyBCoeff {K : Type*} [Field K] : ℕ → K
  | 0 => 1
  | k + 1 => airyBCoeff k / (((3 * k + 3 : ℕ) : K) * ((3 * k + 4 : ℕ) : K))

/-- Truncated even Airy polynomial `f_N(x) = ∑_{k < N} a_k x^{3k}` over any field `K`. -/
def airyFTrunc {K : Type*} [Field K] (N : ℕ) (x : K) : K :=
  ∑ k ∈ range N, airyACoeff k * x ^ (3 * k)

/-- Truncated odd Airy polynomial `g_N(x) = ∑_{k < N} b_k x^{3k+1}` over any field `K`. -/
def airyGTrunc {K : Type*} [Field K] (N : ℕ) (x : K) : K :=
  ∑ k ∈ range N, airyBCoeff k * x ^ (3 * k + 1)

/-- Cleared Airy ODE recurrence `(3k + 2)(3k + 3) a_{k+1} = a_k` over any characteristic-zero field. -/
theorem airyACoeff_step_cleared {K : Type*} [Field K] [CharZero K] (k : ℕ) :
    (((3 * k + 2 : ℕ) : K) * ((3 * k + 3 : ℕ) : K)) * airyACoeff (k + 1) = airyACoeff k := by
  have h1 : ((3 * k + 2 : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have h2 : ((3 * k + 3 : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  simp only [airyACoeff]
  exact mul_div_cancel₀ _ (mul_ne_zero h1 h2)

/-- Cleared Airy ODE recurrence `(3k + 3)(3k + 4) b_{k+1} = b_k` over any characteristic-zero field. -/
theorem airyBCoeff_step_cleared {K : Type*} [Field K] [CharZero K] (k : ℕ) :
    (((3 * k + 3 : ℕ) : K) * ((3 * k + 4 : ℕ) : K)) * airyBCoeff (k + 1) = airyBCoeff k := by
  have h1 : ((3 * k + 3 : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have h2 : ((3 * k + 4 : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  simp only [airyBCoeff]
  exact mul_div_cancel₀ _ (mul_ne_zero h1 h2)

/-- Factorial upper bound `0 ≤ airyACoeff k ≤ 1 / k!` over any strict ordered field `K`. -/
theorem airyACoeff_nonneg_le {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (k : ℕ) : 0 ≤ (airyACoeff k : K) ∧ (airyACoeff k : K) ≤ 1 / (k ! : K) := by
  induction k with
  | zero => simp [airyACoeff]
  | succ k ih =>
    obtain ⟨h0, h1⟩ := ih
    have hd : (0 : K) < ((3 * k + 2 : ℕ) : K) * ((3 * k + 3 : ℕ) : K) := by positivity
    have hk : ((k + 1 : ℕ) : K) ≤ ((3 * k + 2 : ℕ) : K) * ((3 * k + 3 : ℕ) : K) := by
      exact_mod_cast (show k + 1 ≤ (3 * k + 2) * (3 * k + 3) by nlinarith)
    have hfac : (0 : K) < (k ! : K) := by exact_mod_cast Nat.factorial_pos k
    have hfac1 : (0 : K) < ((k + 1)! : K) := by exact_mod_cast Nat.factorial_pos (k + 1)
    refine ⟨div_nonneg h0 hd.le, ?_⟩
    simp only [airyACoeff]
    rw [div_le_div_iff₀ hd hfac1, Nat.factorial_succ, Nat.cast_mul]
    calc airyACoeff k * (((k + 1 : ℕ) : K) * (k ! : K))
        ≤ (1 / (k ! : K)) * (((k + 1 : ℕ) : K) * (k ! : K)) :=
          mul_le_mul_of_nonneg_right h1 (by positivity)
      _ = ((k + 1 : ℕ) : K) := by
        rw [one_div, mul_comm ((k + 1 : ℕ) : K), inv_mul_cancel_left₀ hfac.ne']
      _ ≤ 1 * (((3 * k + 2 : ℕ) : K) * ((3 * k + 3 : ℕ) : K)) := by linarith

/-- Factorial upper bound `0 ≤ airyBCoeff k ≤ 1 / k!` over any strict ordered field `K`. -/
theorem airyBCoeff_nonneg_le {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (k : ℕ) : 0 ≤ (airyBCoeff k : K) ∧ (airyBCoeff k : K) ≤ 1 / (k ! : K) := by
  induction k with
  | zero => simp [airyBCoeff]
  | succ k ih =>
    obtain ⟨h0, h1⟩ := ih
    have hd : (0 : K) < ((3 * k + 3 : ℕ) : K) * ((3 * k + 4 : ℕ) : K) := by positivity
    have hk : ((k + 1 : ℕ) : K) ≤ ((3 * k + 3 : ℕ) : K) * ((3 * k + 4 : ℕ) : K) := by
      exact_mod_cast (show k + 1 ≤ (3 * k + 3) * (3 * k + 4) by nlinarith)
    have hfac : (0 : K) < (k ! : K) := by exact_mod_cast Nat.factorial_pos k
    have hfac1 : (0 : K) < ((k + 1)! : K) := by exact_mod_cast Nat.factorial_pos (k + 1)
    refine ⟨div_nonneg h0 hd.le, ?_⟩
    simp only [airyBCoeff]
    rw [div_le_div_iff₀ hd hfac1, Nat.factorial_succ, Nat.cast_mul]
    calc airyBCoeff k * (((k + 1 : ℕ) : K) * (k ! : K))
        ≤ (1 / (k ! : K)) * (((k + 1 : ℕ) : K) * (k ! : K)) :=
          mul_le_mul_of_nonneg_right h1 (by positivity)
      _ = ((k + 1 : ℕ) : K) := by
        rw [one_div, mul_comm ((k + 1 : ℕ) : K), inv_mul_cancel_left₀ hfac.ne']
      _ ≤ 1 * (((3 * k + 3 : ℕ) : K) * ((3 * k + 4 : ℕ) : K)) := by linarith

end MathlibExt.BesselAiry

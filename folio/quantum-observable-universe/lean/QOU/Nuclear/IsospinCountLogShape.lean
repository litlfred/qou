import QOU.Nuclear.IsospinWeightMultiplicity
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Nuclear.IsospinCountLogShape — `[CommRing R]` & ordered-field secant shape of the weight count

Route F of the nucleus A ≥ 5 portfolio (`docs/audits/2026-11-29-nucleus-routes-formalised.md`),
lifted out of `ℝ` (`0` `ℝ` imports):

1. `scale_eq_cleared`: over **any** `[CommRing R]`, `2 M = 3 A` and `2 s = NZ` give
   `6 A s² = M · NZ²`.
2. `scale_eq`: over any commutative ring with `2`, `3`, `A` units, `s² / M = NZ² / (6 A)`.
3. `log_like_weight_bounds`: over any strict linearly ordered field `K`, **every** multiplicative-to-
   additive functional `L : K → K` obeying the fundamental secant inequalities
   `1 − r⁻¹ ≤ L r ≤ r − 1` (`r > 0`) satisfies
   `−s²/(M − s + 1) ≤ L(C(2M, M−s)) − L(C(2M, M)) ≤ −s²/(M + s)` for `s ≤ M`, `0 < M`.

(The `Real.log` specialisation `log_step`, `log_weight_bounds`, `FlavourCountEnergy`, and
`flavourEnergy_bounds` lives in `QOU.Transcendental.Nuclear.IsospinCountLogShapeReal`.)
-/

namespace QOU.Nuclear.IsospinCountLogShape

open QOU.Nuclear.IsospinWeightMultiplicity

/-- **Denominator-free `[CommRing R]` isospin scale**: `2 M = 3 A` and `2 s = NZ` imply
`6 A s² = M · NZ²` with no division. -/
theorem scale_eq_cleared {R : Type*} [CommRing R] (A M s NZ : R)
    (hM : 2 * M = 3 * A) (hs : 2 * s = NZ) :
    6 * A * s ^ 2 = M * NZ ^ 2 := by
  linear_combination -2 * s ^ 2 * hM + M * (2 * s + NZ) * hs

/-- With `2M = 3A` and `2s = NZ` over any commutative ring in which `2`, `3` and `A` are units,
`s²/M = NZ²/(6A)` (division as `Ring.inverse`). -/
theorem scale_eq {K : Type*} [CommRing K] (A M s NZ : K)
    (hM : 2 * M = 3 * A) (hs : 2 * s = NZ) (hA : IsUnit A) (h2 : IsUnit (2 : K))
    (h3 : IsUnit (3 : K)) :
    s ^ 2 * Ring.inverse M = NZ ^ 2 * Ring.inverse (6 * A) := by
  have hMu : IsUnit M := by
    have h : M = Ring.inverse 2 * (3 * A) := by
      rw [← hM, ← mul_assoc, Ring.inverse_mul_cancel _ h2, one_mul]
    rw [h]; exact h2.ringInverse.mul (h3.mul hA)
  have h6A : IsUnit (6 * A) := by
    rw [show (6 : K) * A = 2 * (3 * A) by ring]; exact h2.mul (h3.mul hA)
  have eM := Ring.mul_inverse_cancel _ hMu
  have e6 := Ring.mul_inverse_cancel _ h6A
  have hc := scale_eq_cleared A M s NZ hM hs
  linear_combination (Ring.inverse M * Ring.inverse (6 * A)) * hc +
    (-(s ^ 2 * Ring.inverse M)) * e6 + (NZ ^ 2 * Ring.inverse (6 * A)) * eM

/-- Cast of `IsospinWeightMultiplicity.weight_step` into any `[CommRing R]`. -/
theorem weight_step_cast {R : Type*} [CommRing R] (M s : ℕ) (hs : s < M) :
    ((2 * M).choose (M - (s + 1)) : R) * ((M : R) + s + 1) =
      ((2 * M).choose (M - s) : R) * ((M : R) - s) := by
  have h := congrArg (Nat.cast (R := R)) (weight_step M s hs)
  push_cast [Nat.cast_sub hs.le] at h
  linear_combination h

/-- One step for any multiplicative-to-additive functional `L : K → K` over a strict ordered field. -/
theorem log_like_step {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (L : K → K) (hL_mul : ∀ a b : K, 0 < a → 0 < b → L (a * b) = L a + L b)
    (M s : ℕ) (hs : s < M) :
    L ((2 * M).choose (M - (s + 1))) =
      L ((2 * M).choose (M - s)) + L (((M : K) - s) / (M + s + 1)) := by
  have hR := weight_step_cast (R := K) M s hs
  have hpos : (0 : K) < M + s + 1 := by positivity
  have hc : (0 : K) < (2 * M).choose (M - s) := by
    exact_mod_cast Nat.choose_pos (by omega)
  have hMs : (0 : K) < (M : K) - s := by
    have : (s : K) < M := by exact_mod_cast hs
    linarith
  have hmul : ((2 * M).choose (M - (s + 1)) : K) =
      (2 * M).choose (M - s) * (((M : K) - s) / (M + s + 1)) := by
    rw [mul_div_assoc', eq_div_iff hpos.ne', hR]
  rw [hmul, hL_mul _ _ hc (div_pos hMs hpos)]

/-- **Ordered-field two-sided weight bound (`0` `Real.log`):** for any `L : K → K` over a strict
linearly ordered field `K` that converts positive products to sums and obeys `1 − r⁻¹ ≤ L r ≤ r − 1`
for `r > 0`, `−s²/(M − s + 1) ≤ L(C(2M, M−s)) − L(C(2M, M)) ≤ −s²/(M + s)`. -/
theorem log_like_weight_bounds {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (L : K → K) (hL_mul : ∀ a b : K, 0 < a → 0 < b → L (a * b) = L a + L b)
    (hL_sec : ∀ r : K, 0 < r → 1 - r⁻¹ ≤ L r ∧ L r ≤ r - 1)
    (M s : ℕ) (hs : s ≤ M) (hM : 0 < M) :
    -((s : K) ^ 2 / (M - s + 1)) ≤
        L ((2 * M).choose (M - s)) - L ((2 * M).choose M) ∧
      L ((2 * M).choose (M - s)) - L ((2 * M).choose M) ≤
        -((s : K) ^ 2 / (M + s)) := by
  induction s with
  | zero => simp
  | succ s ih =>
    have hs' : s < M := by omega
    obtain ⟨ihl, ihu⟩ := ih hs'.le
    rw [log_like_step L hL_mul M s hs']
    have hMs : (0 : K) < (M : K) - s := by
      have : (s : K) < M := by exact_mod_cast hs'
      linarith
    have hp : (0 : K) < M + s + 1 := by positivity
    have hp0 : (0 : K) < M + s := by positivity
    set r := ((M : K) - s) / (M + s + 1) with hr
    have hrpos : 0 < r := div_pos hMs hp
    obtain ⟨hsec_lo, hsec_hi⟩ := hL_sec r hrpos
    have hup : L r ≤ -((2 * (s : K) + 1) / (M + s + 1)) := by
      have e : r - 1 = -((2 * (s : K) + 1) / (M + s + 1)) := by
        rw [hr]
        all_goals try simp only [QStep.stepTwo]
        all_goals try have eq0 := mul_inv_cancel₀ hq
        all_goals try have eq2 := mul_inv_cancel₀ hq2
        all_goals try have eqs := mul_inv_cancel₀ hs
        all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
        all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
        all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
        all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
        all_goals try have hS : S * (q ^ 2 + 1) = q := by linear_combination q * eqs - S * eq0
        all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
        all_goals try subst hST
        · linear_combination (1) * (mul_inv_cancel₀ hp.ne')
      linarith
    have hlo : -((2 * (s : K) + 1) / (M - s)) ≤ L r := by
      have e : 1 - r⁻¹ = -((2 * (s : K) + 1) / (M - s)) := by
        rw [hr, inv_div]
        all_goals try simp only [QStep.stepTwo]
        all_goals try have eq0 := mul_inv_cancel₀ hq
        all_goals try have eq2 := mul_inv_cancel₀ hq2
        all_goals try have eqs := mul_inv_cancel₀ hs
        all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
        all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
        all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
        all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
        all_goals try have hS : S * (q ^ 2 + 1) = q := by linear_combination q * eqs - S * eq0
        all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
        all_goals try subst hST
        · linear_combination (-1) * (mul_inv_cancel₀ hMs.ne')
      linarith
    push_cast
    constructor
    · have h1 : (s : K) ^ 2 / (M - s + 1) ≤ (s : K) ^ 2 / (M - s) :=
        div_le_div_of_nonneg_left (by positivity) hMs (by linarith)
      have e : ((s : K) + 1) ^ 2 / (M - (s + 1) + 1) =
          (s : K) ^ 2 / (M - s) + (2 * s + 1) / (M - s) := by
        rw [show (M : K) - (s + 1) + 1 = M - s by ring]
        all_goals try simp only [QStep.stepTwo]
        all_goals try have eq0 := mul_inv_cancel₀ hq
        all_goals try have eq2 := mul_inv_cancel₀ hq2
        all_goals try have eqs := mul_inv_cancel₀ hs
        all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at eqs
        all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
        all_goals try generalize (q + q⁻¹)⁻¹ = S at eqs ⊢
        all_goals try generalize (q ^ 2 + 1)⁻¹ = T at eq2 ⊢
        all_goals try have hS : S * (q ^ 2 + 1) = q := by linear_combination q * eqs - S * eq0
        all_goals try have hST : S = q * T := by linear_combination (-S) * eq2 + T * (q * eqs - S * eq0)
        all_goals try subst hST
        · ring
      rw [e]; linarith
    · have h1 : (s : K) ^ 2 / (M + s + 1) ≤ (s : K) ^ 2 / (M + s) :=
        div_le_div_of_nonneg_left (by positivity) hp0 (by linarith)
      have e : ((s : K) + 1) ^ 2 / (M + (s + 1)) =
          (s : K) ^ 2 / (M + s + 1) + (2 * s + 1) / (M + s + 1) := by
        rw [show (M : K) + (s + 1) = M + s + 1 by ring]
        all_goals try simp only [QStep.stepTwo]
        all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
        · ring
      rw [e]; linarith

end QOU.Nuclear.IsospinCountLogShape

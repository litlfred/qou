import QOU.BraidsAndKnots.HAdicDrinfeld.ExpTrunc
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Positivity

/-!
# The truncated exponential of the truncated logarithm is `1 + u`

For a nilpotent `u` with `u ^ M = 0` in a commutative `ℚ`-algebra `K`, put

  `logTrunc M u = Σ_{i<M} (−1)^i u^(i+1) / (i + 1)`   (`log (1 + u)`, cut at degree `M`).

Then `expTrunc M (logTrunc M u) = 1 + u` exactly (`expTrunc_logTrunc`), and
`(logTrunc M u) ^ M = 0` (`logTrunc_pow`). So every unit `1 + u` with `u` nilpotent of order `M`
has an exact truncated logarithm, nilpotent of the same order.

The proof is in `ℚ[X]`. Let `ℓ = logPoly M`, `f = expPoly M ℓ` and `d = f − (1 + X)`.
Then `(1 + X) ℓ' = 1 − (−X)^M` (a geometric sum), `f' = ℓ' · expPoly (M−1) ℓ`, so
`(1 + X) d' − d` is divisible by `X^(M−1)`. Comparing coefficients below degree `M − 1` gives
`(k + 1) d_{k+1} = 0` from `d_k = 0`, and `d_0 = 0`; so `X^M ∣ d` (`X_pow_dvd_expPoly_logPoly`).
Evaluating at `u` kills `X^M`.

Exact over `ℚ`; no limit and no numerical value. The exponential is the divided-power one of
`ExpTrunc.lean`, and the derivative step `d(p^[r+1]) = p^[r] dp` is proved from
`(r+1)! p^[r+1] = p^(r+1)` by cancelling in the domain `ℚ[X]`: no factorial is inverted in this
file.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.ExpLog

open Polynomial Finset

/-- `log (1 + X)` cut at degree `M`: `Σ_{i<M} (−1)^i X^(i+1) / (i + 1)`. -/
noncomputable def logPoly (M : ℕ) : ℚ[X] :=
  ∑ i ∈ range M, C ((-1 : ℚ) ^ i / (i + 1)) * X ^ (i + 1)

/-- The divided powers of `ℚ[X]` (Mathlib's unique ones on the unit ideal of a `ℚ`-algebra). -/
noncomputable abbrev dpQ : DividedPowers (⊤ : Ideal ℚ[X]) :=
  open Classical in DividedPowers.RatAlgebra.dividedPowers (⊤ : Ideal ℚ[X])

/-- `exp p` cut at degree `M`: the divided-power exponential `Σ_{r<M} p^[r]`. -/
noncomputable def expPoly (M : ℕ) (p : ℚ[X]) : ℚ[X] := expTrunc M p

theorem expPoly_eq (M : ℕ) (p : ℚ[X]) : expPoly M p = ∑ r ∈ range M, dpQ.dpow r p := by
  classical
  rfl

theorem derivative_logPoly (M : ℕ) : derivative (logPoly M) = ∑ i ∈ range M, (-X) ^ i := by
  unfold logPoly
  rw [derivative_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [derivative_C_mul_X_pow, Nat.add_sub_cancel]
  have hne : ((i : ℚ) + 1) ≠ 0 := by positivity
  have h : (-1 : ℚ) ^ i / (i + 1) * ((i + 1 : ℕ) : ℚ) = (-1) ^ i := by
    push_cast; exact div_mul_cancel₀ _ hne
  rw [h, neg_pow (X : ℚ[X]) i, C_pow, C_neg, C_1]

theorem one_add_X_mul_derivative_logPoly (M : ℕ) :
    (1 + X) * derivative (logPoly M) = 1 - (-X) ^ M := by
  rw [derivative_logPoly, mul_comm, ← geom_sum_mul_neg, sub_neg_eq_add]

theorem logPoly_eq_X_mul (M : ℕ) :
    logPoly M = X * ∑ i ∈ range M, C ((-1 : ℚ) ^ i / (i + 1)) * X ^ i := by
  rw [logPoly, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  ring

theorem expPoly_succ (m : ℕ) (p : ℚ[X]) :
    expPoly (m + 1) p = expPoly m p + dpQ.dpow m p := by
  rw [expPoly_eq, expPoly_eq, sum_range_succ]

/-- `d(p^[r+1]) = p^[r] · dp`: from `(r+1)! p^[r+1] = p^(r+1)`, cancelling `(r+1)!` in the
domain `ℚ[X]`. -/
theorem derivative_dpow_succ (r : ℕ) (p : ℚ[X]) :
    derivative (dpQ.dpow (r + 1) p) = dpQ.dpow r p * derivative p := by
  have hm : p ∈ (⊤ : Ideal ℚ[X]) := Submodule.mem_top
  have h1 := dpQ.factorial_mul_dpow_eq_pow (n := r + 1) hm
  have h0 := dpQ.factorial_mul_dpow_eq_pow (n := r) hm
  have hne : (((r + 1).factorial : ℕ) : ℚ[X]) ≠ 0 := by
    rw [← C_eq_natCast, Ne, C_eq_zero]; exact_mod_cast (Nat.factorial_pos _).ne'
  refine mul_left_cancel₀ hne ?_
  have hd := congrArg derivative h1
  rw [derivative_natCast_mul, derivative_pow, Nat.add_sub_cancel, ← h0] at hd
  rw [hd, Nat.factorial_succ, Nat.cast_mul, ← C_eq_natCast (n := r + 1)]
  ring

theorem derivative_expPoly_succ (m : ℕ) (p : ℚ[X]) :
    derivative (expPoly (m + 1) p) = derivative p * expPoly m p := by
  have hm : p ∈ (⊤ : Ideal ℚ[X]) := Submodule.mem_top
  rw [expPoly_eq, sum_range_succ', derivative_add, derivative_sum, expPoly_eq, mul_sum,
    dpQ.dpow_zero hm, derivative_one, add_zero]
  refine sum_congr rfl fun r _ => ?_
  rw [derivative_dpow_succ, mul_comm]

/-- `eval 0 (expPoly M (logPoly M)) = 1` for `M ≥ 1`. -/
theorem eval_zero_expPoly_logPoly (m : ℕ) : eval 0 (expPoly (m + 1) (logPoly (m + 1))) = 1 := by
  have hℓ : eval 0 (logPoly (m + 1)) = 0 := by
    rw [logPoly_eq_X_mul, eval_mul, eval_X, zero_mul]
  rw [expPoly, expTrunc_eq_sum_smul, sum_range_succ', eval_add, eval_finset_sum]
  rw [sum_eq_zero fun r _ => by
    rw [smul_eq_C_mul, eval_mul, eval_pow, hℓ, zero_pow (Nat.succ_ne_zero r), mul_zero]]
  simp

/-- **`X^M ∣ exp(log(1 + X)) − (1 + X)`**, truncated at degree `M`. -/
theorem X_pow_dvd_expPoly_logPoly (M : ℕ) :
    X ^ M ∣ expPoly M (logPoly M) - (1 + X) := by
  rcases M with _ | m
  · simp
  set ℓ := logPoly (m + 1)
  set d := expPoly (m + 1) ℓ - (1 + X) with hd
  -- `(1 + X) d' − d = X^m · s`
  have hrel : X ^ m ∣ (1 + X) * derivative d - d := by
    have hd' : derivative d = derivative ℓ * expPoly m ℓ - 1 := by
      rw [hd, derivative_sub, derivative_expPoly_succ, derivative_add, derivative_one,
        derivative_X, zero_add]
    obtain ⟨g, hg⟩ : ∃ g, ℓ = X * g := ⟨_, logPoly_eq_X_mul _⟩
    have hdp : dpQ.dpow m ℓ = X ^ m * dpQ.dpow m g := by
      rw [hg, dpQ.dpow_mul Submodule.mem_top]
    refine ⟨-(dpQ.dpow m g) - (-1) ^ (m + 1) * X * expPoly m ℓ, ?_⟩
    rw [hd', hd, expPoly_succ, mul_sub, ← mul_assoc, one_add_X_mul_derivative_logPoly, hdp]
    ring
  have hcoeff : ∀ k < m, ((1 + X) * derivative d - d).coeff k = 0 :=
    (X_pow_dvd_iff).mp hrel
  -- coefficients of `d` vanish below `m + 1`
  have hzero : ∀ k ≤ m, d.coeff k = 0 := by
    intro k
    induction k with
    | zero =>
      intro _
      rw [coeff_zero_eq_eval_zero, hd, eval_sub, eval_zero_expPoly_logPoly]
      simp
    | succ k ih =>
      intro hk
      have h := hcoeff k (by omega)
      have hdk := ih (by omega)
      have hXk : (X * derivative d).coeff k = 0 := by
        rcases k with _ | j
        · simp
        · rw [coeff_X_mul, coeff_derivative]
          rw [show j + 1 = Nat.succ j from rfl] at hdk
          simp [hdk]
      rw [coeff_sub, add_mul, one_mul, coeff_add, hXk, add_zero, hdk, sub_zero,
        coeff_derivative] at h
      have hk0 : ((k : ℚ) + 1) ≠ 0 := by positivity
      exact (mul_eq_zero.mp h).resolve_right hk0
  exact (X_pow_dvd_iff).mpr fun k hk => hzero k (by omega)

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- `log (1 + u)` cut at degree `M`. -/
noncomputable def logTrunc (M : ℕ) (u : K) : K := aeval u (logPoly M)

theorem logTrunc_eq_sum (M : ℕ) (u : K) :
    logTrunc M u = ∑ i ∈ range M, ((-1 : ℚ) ^ i / (i + 1)) • u ^ (i + 1) := by
  simp [logTrunc, logPoly, Algebra.smul_def]

theorem aeval_expPoly (M : ℕ) (p : ℚ[X]) (u : K) :
    aeval u (expPoly M p) = expTrunc M (aeval u p) := by
  rw [expTrunc_eq_sum_smul, expPoly, expTrunc_eq_sum_smul, map_sum]
  refine sum_congr rfl fun r _ => ?_
  rw [map_smul, map_pow]

/-- **The truncated logarithm is nilpotent of the same order.** -/
theorem logTrunc_pow {M : ℕ} {u : K} (hu : u ^ M = 0) : logTrunc M u ^ M = 0 := by
  rw [logTrunc, logPoly_eq_X_mul, map_mul, aeval_X, mul_pow, hu, zero_mul]

/-- **`exp (log (1 + u)) = 1 + u`, exactly**, for `u ^ M = 0`. -/
theorem expTrunc_logTrunc {M : ℕ} {u : K} (hu : u ^ M = 0) :
    expTrunc M (logTrunc M u) = 1 + u := by
  obtain ⟨g, hg⟩ := X_pow_dvd_expPoly_logPoly M
  have h := congrArg (aeval u) hg
  rw [map_sub, map_mul, map_pow, aeval_X, hu, zero_mul, aeval_expPoly, map_add, map_one,
    aeval_X, sub_eq_zero] at h
  exact h

end QOU.BraidsAndKnots.HAdicDrinfeld.ExpLog

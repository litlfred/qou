import QOU.Core.NewtonDifferencePower
import MathlibExt.HasseNewtonZeta
import MathlibExt.HasseDividedPower

/-!
# Algebraic negative-integer and `s = 1` identities for the Hasse `PowerSequence` family

Hoisted from `QOU.Transcendental.Zeta.HasseConvergence` and
`QOU.Transcendental.Zeta.HasseFractionalDividedPower` (per-theorem strangler, bean `qou-tnz0`):
every identity at `s = −m` (`m ∈ ℕ`) and `s = 1` follows purely algebraically from
`QOU.Core.NewtonDifferencePower.PowerSequence` (`seq_at_zero` and `seq_shift`) over any
`ℚ`-algebra `R` (`0` `cpow`, `0` `[Field]` binders, `0` `field_simp`, `0` limits).
-/

set_option autoImplicit false

namespace QOU.Core.HasseDeltaNegNat

open QOU.Core.NewtonDifference QOU.Core.NewtonDifferencePower

section RatAlgebra

variable {R : Type*} [CommRing R] [Algebra ℚ R] [PowerSequence R]

/-- At `s = −m`, `Δ_n(−m)` is the image of `HasseNewton.d n m` in `R`. -/
theorem delta_neg_nat_alg (n m : ℕ) :
    delta n (-(m : R)) = algebraMap ℚ R (HasseNewton.d n m) := by
  rw [delta, fwdDiff, HasseNewton.d, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [seq_neg_nat]
  simp only [map_mul, map_pow, map_neg, map_one, map_natCast, map_add]

/-- At `s = −m`, `Δ_n(−m) = (−1)^n n! S(m+1, n+1)` in any `ℚ`-algebra. -/
theorem delta_neg_nat_stirling_alg (n m : ℕ) :
    delta n (-(m : R)) = algebraMap ℚ R (HasseNewton.d n m) ∧
      algebraMap ℚ R (HasseNewton.d n m) =
        (-1 : R) ^ n * (n.factorial : R) * (Nat.stirlingSecond (m + 1) (n + 1) : R) := by
  refine ⟨delta_neg_nat_alg n m, ?_⟩
  have h := congrArg (algebraMap ℚ R) (HasseDividedPower.d_eq_stirlingSecond n m)
  simpa only [map_mul, map_pow, map_neg, map_one, map_natCast] using h

/-- At `s = 1`, `seq 1 k = 1 / (k + 1)` in any `ℚ`-algebra `R` (no field hypothesis needed). -/
theorem seq_one_alg (k : ℕ) :
    PowerSequence.seq (1 : R) k = algebraMap ℚ R (1 / ((k : ℚ) + 1)) := by
  have hinv : algebraMap ℚ R (1 / ((k : ℚ) + 1)) * ((k : R) + 1) = 1 := by
    have hq : (1 / ((k : ℚ) + 1)) * ((k : ℚ) + 1) = 1 :=
      one_div_mul_cancel (by positivity)
    simpa only [map_mul, map_add, map_natCast, map_one] using congrArg (algebraMap ℚ R) hq
  calc PowerSequence.seq (1 : R) k
      = (algebraMap ℚ R (1 / ((k : ℚ) + 1)) * ((k : R) + 1)) * PowerSequence.seq (1 : R) k := by
        rw [hinv, one_mul]
    _ = algebraMap ℚ R (1 / ((k : ℚ) + 1)) * (((k : R) + 1) * PowerSequence.seq (1 : R) k) := by
        rw [mul_assoc]
    _ = algebraMap ℚ R (1 / ((k : ℚ) + 1)) := by
        rw [mul_seq_one, mul_one]

/-- At `s = 1`, `Δ_n(1) = 1 / (n + 1)` in any `ℚ`-algebra `R`. -/
theorem delta_one_alg (n : ℕ) :
    delta n (1 : R) = algebraMap ℚ R (1 / ((n : ℚ) + 1)) := by
  have h := congrArg (algebraMap ℚ R) (HasseDividedPower.hasseTerm_one n).1
  simp only [HasseDividedPower.hasseTermOne, map_sum, map_div₀] at h
  rw [delta, fwdDiff, ← h]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [seq_one_alg]
  have hq : ((-1 : ℚ) ^ k * (n.choose k : ℚ)) / ((k : ℚ) + 1) =
      ((-1 : ℚ) ^ k * (n.choose k : ℚ)) * (1 / ((k : ℚ) + 1)) := div_eq_mul_one_div _ _
  have hm := congrArg (algebraMap ℚ R) hq
  simpa only [map_mul, map_pow, map_neg, map_one, map_natCast] using hm.symm

end RatAlgebra

end QOU.Core.HasseDeltaNegNat

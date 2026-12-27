import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.EvenPeriodicPartialThetaAdd

/-!
# `offMult_unbounded`

A step of `RationalTwist`.

Archimedean step: T2 offMult_unbounded
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The function with value `0` on the multiples of `P` and value `1` elsewhere. -/
def offMult (P : ℕ) (n : ℤ) : ℂ := if (P : ℤ) ∣ n then 0 else 1

/-- The partial theta series of `offMult` is unbounded at `0`. -/
theorem offMult_unbounded {P : ℕ} (hP : 2 ≤ P) (hq : QCoeff (sq (offMult P))) (L : ℂ) :
    ¬ Tendsto (fun t : ℝ => partialTheta (offMult P) (I * t)) (𝓝[>] 0) (𝓝 L) := by
  intro h
  -- the terms are nonnegative real numbers
  have hv : ∀ n : ℕ, offMult P n = ((if P ∣ n then 0 else 1 : ℝ) : ℂ) := fun n => by
    rw [offMult]; simp only [Int.natCast_dvd_natCast]; split_ifs <;> simp
  have hle : ∀ K : ℕ, (∑ n ∈ Finset.range K, (n : ℝ) * (if P ∣ n then 0 else 1)) ≤ L.re := fun K =>
      by
    have h1 : Tendsto (fun t : ℝ => ∑ n ∈ Finset.range K,
        (n : ℝ) * (if P ∣ n then 0 else 1) * Real.exp (-(2 * π * n ^ 2 * t))) (𝓝[>] 0)
        (𝓝 (∑ n ∈ Finset.range K, (n : ℝ) * (if P ∣ n then 0 else 1))) := by
      have : Continuous fun t : ℝ => ∑ n ∈ Finset.range K,
        (n : ℝ) * (if P ∣ n then 0 else 1) * Real.exp (-(2 * π * n ^ 2 * t)) := by fun_prop
      have h2 := (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      simpa using h2
    refine le_of_tendsto_of_tendsto h1 ((continuous_re.tendsto L).comp h)
      (eventually_nhdsWithin_of_forall fun t ht => ?_)
    have ht' : 0 < (I * t : ℂ).im := by simpa using ht
    have hterm : ∀ n : ℕ, ((n : ℂ) * offMult P n * exp (2 * π * I * n ^ 2 * (I * t))).re =
        n * (if P ∣ n then 0 else 1) * Real.exp (-(2 * π * n ^ 2 * t)) := fun n => by
      have e : 2 * π * I * n ^ 2 * (I * t) = ((-(2 * π * n ^ 2 * t) : ℝ) : ℂ) := by
        push_cast; linear_combination (2 * π * n ^ 2 * t : ℂ) * I_sq
      rw [hv, e, ← ofReal_exp, ← ofReal_natCast, ← ofReal_mul, ← ofReal_mul, ofReal_re]
    have h3 := hasSum_re (hasSum_partialTheta hq ht')
    refine le_trans (le_of_eq ?_) (sum_le_hasSum (Finset.range K) (fun n _ => ?_) h3)
    · refine Finset.sum_congr rfl fun n _ => (hterm n).symm
    · rw [hterm]; positivity
  -- the partial sums are unbounded
  obtain ⟨M, hM⟩ := exists_nat_gt L.re
  have h1 := hle (P * M + 2)
  have h2 : (M : ℝ) ≤ ∑ n ∈ Finset.range (P * M + 2), (n : ℝ) * (if P ∣ n then 0 else 1) := by
    have h3 : ¬ P ∣ P * M + 1 := fun h => by
      have := (Nat.dvd_add_right (dvd_mul_right P M)).1 h
      have := Nat.le_of_dvd one_pos this
      omega
    refine le_trans ?_ (Finset.single_le_sum (f := fun n : ℕ => (n : ℝ) * (if P ∣ n then 0 else 1))
      (fun n _ => by positivity) (Finset.mem_range.2 (show P * M + 1 < P * M + 2 by omega)))
    simp only [h3, if_false, mul_one]
    exact_mod_cast (Nat.le_mul_of_pos_left M (by omega)).trans (Nat.le_succ _)
  linarith

end MathlibExt.PartialTheta

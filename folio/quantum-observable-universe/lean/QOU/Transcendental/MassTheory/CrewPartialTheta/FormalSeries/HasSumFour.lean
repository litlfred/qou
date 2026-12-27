import QOU.Transcendental.MassTheory.CrewPartialTheta.LateralSum
import Mathlib.NumberTheory.ZetaValues

/-!
# Resurgence of partial theta series: the asymptotic series and its Borel transform: `hasSum_four`

A step of `FormalSeries`.

Archimedean step: T2 hasSum_four
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The sum of the values of `g` against a Bernoulli polynomial. -/
noncomputable def bernSum (N : ℕ) (g : ℤ → ℂ) (k : ℕ) : ℂ :=
  ∑ m ∈ Finset.range N, g m * ((Polynomial.map (algebraMap ℚ ℝ)
    (Polynomial.bernoulli k)).eval ((m : ℝ) / N) : ℝ)

/-- The asymptotic series, in the variable `1/x`: the coefficient of `x^{-n}` is
`(-1)^{n+1} N^{2n+1} / ((2n+2) n! b^n) Σ_m g(m) B_{2n+2}(m/N)`. -/
noncomputable def formalSeries (N b : ℕ) (g : ℤ → ℂ) : PowerSeries ℂ := PowerSeries.mk fun n =>
  (-1) ^ (n + 1) * N ^ (2 * n + 1) / ((2 * n + 2) * n.factorial * b ^ n) * bernSum N g (2 * n + 2)

/-- The Borel transform `Σ a_n p^{n-1} / (n-1)!` of a series `Σ a_n x^{-n}`, without the term in
`a_0`. -/
noncomputable def borelSeries (φ : PowerSeries ℂ) : PowerSeries ℂ :=
  PowerSeries.mk fun n => PowerSeries.coeff (n + 1) φ / n.factorial

theorem hasSum_four {k : ℕ} (hk : k ≠ 0) (N : ℕ) (g : ℤ → ℂ) :
    HasSum (fun l : ℕ => four N g l / l ^ (2 * k))
      ((-1) ^ (k + 1) * (2 * π) ^ (2 * k) / 2 / (2 * k).factorial * bernSum N g (2 * k)) := by
  have h1 : ∀ m ∈ Finset.range N, HasSum (fun l : ℕ => g m * (((1 / (l : ℝ) ^ (2 * k) *
      Real.cos (2 * π * l * ((m : ℝ) / N)) : ℝ)) : ℂ)) (g m * (((-1 : ℝ) ^ (k + 1) *
        (2 * π) ^ (2 * k) / 2 / (2 * k).factorial * (Polynomial.map (algebraMap ℚ ℝ)
          (Polynomial.bernoulli (2 * k))).eval ((m : ℝ) / N) : ℝ) : ℂ)) := fun m hm => by
    have hN : (0 : ℝ) < N := by exact_mod_cast (Nat.zero_le _).trans_lt (Finset.mem_range.1 hm)
    have h2 : (m : ℝ) ≤ N := by exact_mod_cast (Finset.mem_range.1 hm).le
    exact (hasSum_ofReal.2 (hasSum_one_div_nat_pow_mul_cos hk
      ⟨by positivity, (div_le_one hN).2 h2⟩)).mul_left _
  have h2 := hasSum_sum h1
  convert h2 using 1
  · funext l
    rw [four, Finset.sum_div]
    refine Finset.sum_congr rfl fun m _ => ?_
    push_cast
    rw [show (2 * π * l * (m / N) : ℂ) = 2 * π * m * l / N by ring]; ring
  · rw [bernSum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    push_cast; ring

end MathlibExt.PartialTheta

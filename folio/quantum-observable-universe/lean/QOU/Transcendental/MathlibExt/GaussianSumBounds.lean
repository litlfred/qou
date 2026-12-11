/-
  DISCRETE GAUSSIAN SUMS AGAINST THE GAUSSIAN INTEGRAL, BOTH WAYS.

  For `a > 0` the half-line sum of `e^{−a m²}` is within one term of the
  half-line integral `∫_0^∞ e^{−a x²} dx = ½√(π/a)`:

      Σ_{i<n} e^{−a (i+1)²}            ≤  ½√(π/a)                         (above)
      Σ_{m<n+1} e^{−a m²}              ≥  ½√(π/a) − e^{−a (n+1)²}/(a (n+1)) (below)

  The first is the right Riemann sum of an antitone function; the second the
  left Riemann sum, plus the tail `∫_T^∞ e^{−a x²} ≤ ∫_T^∞ e^{−a T x} = e^{−aT²}/(aT)`.

  These are the Gaussian-window steps of a Laplace evaluation, with no `ε–δ`:
  every bound is a closed form in `a` and `n`.

  Archimedean (ℝ, Lebesgue integral).  Lives under `QOU/Transcendental/`.
-/
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.GaussianSumBounds.AntitoneOnExpNegMulSq
import QOU.Transcendental.MathlibExt.GaussianSumBounds.IntegralExpNegMulSqLeHalf
import QOU.Transcendental.MathlibExt.GaussianSumBounds.SumExpNegMulSuccSqLe
import QOU.Transcendental.MathlibExt.GaussianSumBounds.IntegralIoiExpNegMulSqLe

/-!
# GaussianSumBounds

Archimedean step: T2 half_sqrt_sub_tail_le_sum_exp_neg_mul_sq

The other archimedean statements of this file are a chain of modules under
`GaussianSumBounds/`, one each (`qou-lean-rules` §7e).
-/

namespace MathlibExt

open Real MeasureTheory Set

/-- **Gaussian sum, below.**
`Σ_{m<n+1} e^{−a m²} ≥ ½√(π/a) − e^{−a (n+1)²}/(a (n+1))`. -/
theorem half_sqrt_sub_tail_le_sum_exp_neg_mul_sq {a : ℝ} (ha : 0 < a) (n : ℕ) :
    √(π / a) / 2 - Real.exp (-a * ((n : ℝ) + 1) ^ 2) / (a * ((n : ℝ) + 1))
      ≤ ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
  set T : ℝ := (n : ℝ) + 1 with hTdef
  clear_value T
  have hT : 0 < T := by rw [hTdef]; positivity
  -- left Riemann sum dominates the integral over `[0, T]`
  have hanti := antitoneOn_exp_neg_mul_sq ha.le (Icc (0:ℝ) (0 + ((n + 1 : ℕ) : ℝ)))
    (fun x hx => hx.1)
  have hsum := AntitoneOn.integral_le_sum hanti
  have hsum' : ∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)
      ≤ ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
    have e1 : (0:ℝ) + ((n + 1 : ℕ) : ℝ) = T := by rw [hTdef]; push_cast; ring
    rw [e1] at hsum
    calc ∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)
        ≤ ∑ i ∈ Finset.range (n + 1), Real.exp (-a * ((0:ℝ) + i) ^ 2) := hsum
      _ = ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [zero_add]
  -- the half-line integral splits at `T`
  have hsplit : √(π / a) / 2
      = (∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)) + ∫ x in Ioi T, Real.exp (-a * x ^ 2) := by
    rw [← integral_gaussian_Ioi a, intervalIntegral.integral_of_le hT.le,
      ← Ioc_union_Ioi_eq_Ioi hT.le]
    have hdisj : Disjoint (Ioc (0:ℝ) T) (Ioi T) :=
      Set.disjoint_left.mpr fun x hx1 hx2 => absurd hx1.2 (not_le.mpr hx2)
    rw [setIntegral_union hdisj measurableSet_Ioi
      (integrable_exp_neg_mul_sq ha).integrableOn (integrable_exp_neg_mul_sq ha).integrableOn]
  have htail := integral_Ioi_exp_neg_mul_sq_le ha hT
  rw [hsplit]
  linarith

end MathlibExt

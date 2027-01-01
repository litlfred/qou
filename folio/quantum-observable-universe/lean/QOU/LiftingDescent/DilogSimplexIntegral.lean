import Mathlib

/-!
# Dilogarithm as the iterated integral over the 2-simplex (analytic core)

Analytic half of `prop:dilogarithm-heisenberg-simplex-integral`
(`folio/meqou-geometry-and-mass/mass-endomorphism/dilogarithm-heisenberg-simplex-integral.md`);
the group-theoretic half is `QOU.LiftingDescent.HeisenbergIteratedIntegral.prod_steps`.

For real `0 < z < 1`:

* `∫₀ᵗ ds/(1+s) = log(1+t)`  (`inner_integral_eq_log`, any `t ≥ 0`);
* `∫₀ᶻ (1/t) ∫₀ᵗ ds/(1+s) dt = ∑' n, (-1)^n z^(n+1)/(n+1)^2`  (`iterated_integral_eq_tsum`),
  the right side being `-Li₂(-z)`;
* the same value as `∫₀ᶻ log(1+t)/t dt`  (`integral_log_one_add_div_eq_tsum`).

Proof: expand `log(1+t)/t = ∑ (-1)^n t^n/(n+1)` (Mathlib's `hasSum_pow_div_log_of_abs_lt_one`)
and integrate termwise by dominated convergence with the geometric bound `zⁿ`.
The set-integral (Fubini) form over `{0 < s < t < z}` is not stated here.
-/

open intervalIntegral MeasureTheory Set Real

namespace QOU.LiftingDescent.DilogSimplexIntegral

/-- Inner integral: `∫₀ᵗ ds/(1+s) = log (1+t)` for `t ≥ 0`. -/
theorem inner_integral_eq_log {t : ℝ} (ht : 0 ≤ t) :
    ∫ s in (0:ℝ)..t, 1 / (1 + s) = Real.log (1 + t) := by
  have h := intervalIntegral.integral_comp_add_left (fun x : ℝ => 1 / x) (a := 0) (b := t) 1
  rw [h, integral_one_div]
  · simp
  · rw [add_zero, uIcc_of_le (by linarith)]
    intro hmem; linarith [hmem.1]

/-- Termwise series: `log(1+t)/t = ∑ (-1)^n t^n/(n+1)` for `0 < t < 1`. -/
theorem hasSum_log_one_add_div {t : ℝ} (ht0 : 0 < t) (ht1 : t < 1) :
    HasSum (fun n : ℕ => (-1) ^ n * t ^ n / (n + 1)) ((1 / t) * Real.log (1 + t)) := by
  have habs : |(-t)| < 1 := by rw [abs_neg, abs_of_pos ht0]; exact ht1
  have h := (hasSum_pow_div_log_of_abs_lt_one habs).mul_left (-(1 / t))
  rw [sub_neg_eq_add] at h
  convert h using 1
  · funext n
    have htne : t ≠ 0 := ht0.ne'
    rw [pow_succ, neg_pow]
    field_simp
    ring
  · ring

/-- Termwise integral: `∫₀ᶻ (-1)^n t^n/(n+1) dt = (-1)^n z^(n+1)/(n+1)^2`. -/
theorem integral_term (z : ℝ) (n : ℕ) :
    ∫ t in (0:ℝ)..z, (-1) ^ n * t ^ n / (n + 1) = (-1) ^ n * z ^ (n + 1) / (n + 1) ^ 2 := by
  rw [intervalIntegral.integral_div, intervalIntegral.integral_const_mul, integral_pow]
  have : (n : ℝ) + 1 ≠ 0 := by positivity
  field_simp
  simp

/-- **Analytic core of `prop:dilogarithm-heisenberg-simplex-integral`**, `HasSum` form:
for `0 < z < 1` the iterated integral `∫₀ᶻ (1/t) ∫₀ᵗ ds/(1+s) dt` is the sum of the
series `∑ₙ (-1)^n z^(n+1)/(n+1)²` (that is, `-Li₂(-z)`). -/
theorem hasSum_iterated_integral {z : ℝ} (hz0 : 0 < z) (hz1 : z < 1) :
    HasSum (fun n : ℕ => (-1) ^ n * z ^ (n + 1) / (n + 1) ^ 2)
      (∫ t in (0:ℝ)..z, (1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s))) := by
  have key := intervalIntegral.hasSum_integral_of_dominated_convergence
    (μ := volume) (a := 0) (b := z)
    (F := fun (n : ℕ) (t : ℝ) => (-1) ^ n * t ^ n / (n + 1))
    (f := fun t => (1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s)))
    (fun n _ => z ^ n)
    (fun n => (Continuous.aestronglyMeasurable (by fun_prop)))
    (by
      intro n
      refine Filter.Eventually.of_forall (fun t ht => ?_)
      rw [uIoc_of_le hz0.le] at ht
      have ht0 : 0 ≤ t := ht.1.le
      rw [Real.norm_eq_abs, abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
        abs_of_nonneg (pow_nonneg ht0 n), abs_of_pos (by positivity : (0:ℝ) < n + 1)]
      calc t ^ n / (n + 1) ≤ t ^ n / 1 := by
            gcongr; linarith [(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
        _ = t ^ n := div_one _
        _ ≤ z ^ n := pow_le_pow_left₀ ht0 ht.2 n)
    (Filter.Eventually.of_forall (fun t _ =>
      summable_geometric_of_lt_one hz0.le hz1))
    (by simp)
    (by
      refine Filter.Eventually.of_forall (fun t ht => ?_)
      rw [uIoc_of_le hz0.le] at ht
      show HasSum _ ((1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s)))
      rw [inner_integral_eq_log ht.1.le]
      exact hasSum_log_one_add_div ht.1 (lt_of_le_of_lt ht.2 hz1))
  simpa only [integral_term] using key

/-- **Analytic core of `prop:dilogarithm-heisenberg-simplex-integral`**, value form:
for `0 < z < 1`,
`∫₀ᶻ (1/t) (∫₀ᵗ ds/(1+s)) dt = ∑' n, (-1)^n z^(n+1)/(n+1)²` `(= -Li₂(-z))`. -/
theorem iterated_integral_eq_tsum {z : ℝ} (hz0 : 0 < z) (hz1 : z < 1) :
    ∫ t in (0:ℝ)..z, (1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s)) =
      ∑' n : ℕ, (-1) ^ n * z ^ (n + 1) / (n + 1) ^ 2 :=
  (hasSum_iterated_integral hz0 hz1).tsum_eq.symm

/-- The same value written as `∫₀ᶻ log(1+t)/t dt`. -/
theorem integral_log_one_add_div_eq_tsum {z : ℝ} (hz0 : 0 < z) (hz1 : z < 1) :
    ∫ t in (0:ℝ)..z, Real.log (1 + t) / t =
      ∑' n : ℕ, (-1) ^ n * z ^ (n + 1) / (n + 1) ^ 2 := by
  rw [← iterated_integral_eq_tsum hz0 hz1]
  refine intervalIntegral.integral_congr (fun t ht => ?_)
  rw [uIcc_of_le hz0.le] at ht
  rw [inner_integral_eq_log ht.1, one_div_mul_eq_div]

end QOU.LiftingDescent.DilogSimplexIntegral


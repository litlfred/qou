import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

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
Fubini form: with `simplex z = {(s, t) : 0 < s < t < z} ⊆ ℝ × ℝ`, the integrand
`1/((1+s) t)` is integrable on `simplex z` for every real `z` (`integrableOn_simplex`), and
for `0 < z < 1`, `∫_{simplex z} ds dt/((1+s) t) = ∑' n, (-1)^n z^(n+1)/(n+1)^2`
(`setIntegral_simplex_eq_tsum`). Proof: Tonelli slices via `integrable_prod_iff'` (the slice
integral is `log(1+t)/t ≤ 1`), then `integral_prod_symm` and the iterated form above.
Not done here: identification of the series with Mathlib's `Li₂` (no such definition is used).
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
    have hn1 : (n : ℝ) + 1 ≠ 0 := by positivity
    have hpow : (-t) ^ (n + 1) = -((-1) ^ n * t ^ n * t) := by
      rw [pow_succ, neg_eq_neg_one_mul, mul_pow]; ring
    rw [hpow, neg_div, neg_mul_neg, div_mul_div_comm,
      div_eq_div_iff hn1 (mul_ne_zero htne hn1)]
    ring
  · ring

/-- Termwise integral: `∫₀ᶻ (-1)^n t^n/(n+1) dt = (-1)^n z^(n+1)/(n+1)^2`. -/
theorem integral_term (z : ℝ) (n : ℕ) :
    ∫ t in (0:ℝ)..z, (-1) ^ n * t ^ n / (n + 1) = (-1) ^ n * z ^ (n + 1) / (n + 1) ^ 2 := by
  rw [intervalIntegral.integral_div, intervalIntegral.integral_const_mul, integral_pow]
  have hn1 : (n : ℝ) + 1 ≠ 0 := by positivity
  simp only [zero_pow (Nat.succ_ne_zero n), sub_zero]
  rw [div_eq_div_iff hn1 (pow_ne_zero 2 hn1)]
  rw [mul_div_assoc', div_mul_eq_mul_div, div_eq_iff hn1]
  ring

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

/-- The open 2-simplex `{(s, t) : 0 < s < t < z}` in `ℝ × ℝ` (first coordinate `s`,
second coordinate `t`). -/
def simplex (z : ℝ) : Set (ℝ × ℝ) := {p | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < z}

theorem measurableSet_simplex (z : ℝ) : MeasurableSet (simplex z) := by
  unfold simplex
  refine (measurableSet_lt measurable_const measurable_fst).inter
    ((measurableSet_lt measurable_fst measurable_snd).inter
      (measurableSet_lt measurable_snd measurable_const))

/-- Slice form of the simplex indicator: fixing `t`, the section is `Ioo 0 t` when
`t ∈ Ioo 0 z` and empty otherwise. -/
theorem indicator_simplex_eq (z s t : ℝ) :
    (simplex z).indicator (fun p : ℝ × ℝ => 1 / ((1 + p.1) * p.2)) (s, t) =
      (Ioo 0 z).indicator (fun t => (Ioo 0 t).indicator (fun s => 1 / ((1 + s) * t)) s) t := by
  by_cases h : 0 < s ∧ s < t ∧ t < z
  · have h1 : (s, t) ∈ simplex z := h
    have h2 : t ∈ Ioo (0:ℝ) z := ⟨by linarith [h.1, h.2.1], h.2.2⟩
    have h3 : s ∈ Ioo (0:ℝ) t := ⟨h.1, h.2.1⟩
    rw [indicator_of_mem h1, indicator_of_mem h2, indicator_of_mem h3]
  · have h1 : (s, t) ∉ simplex z := h
    rw [indicator_of_notMem h1]
    by_cases h2 : t ∈ Ioo (0:ℝ) z
    · rw [indicator_of_mem h2, indicator_of_notMem]
      rintro ⟨hs0, hst⟩
      exact h ⟨hs0, hst, h2.2⟩
    · rw [indicator_of_notMem h2]

/-- Inner slice integral: for `0 < t`, `∫_{s ∈ (0,t)} ds/((1+s) t) = (1/t) ∫₀ᵗ ds/(1+s)`. -/
theorem slice_integral {t : ℝ} (ht : 0 < t) :
    ∫ s in Ioo 0 t, 1 / ((1 + s) * t) = (1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s)) := by
  rw [intervalIntegral.integral_of_le ht.le, integral_Ioc_eq_integral_Ioo,
    ← MeasureTheory.integral_const_mul]
  refine setIntegral_congr_fun measurableSet_Ioo (fun s _ => ?_)
  show 1 / ((1 + s) * t) = 1 / t * (1 / (1 + s))
  rw [mul_comm (1 + s) t, one_div_mul_one_div, mul_comm]

theorem slice_integrableOn {t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun s : ℝ => 1 / ((1 + s) * t)) (Ioo 0 t) := by
  refine (ContinuousOn.integrableOn_Icc ?_).mono_set Ioo_subset_Icc_self
  refine continuousOn_const.div (by fun_prop) (fun s hs => ?_)
  have : 0 < 1 + s := by linarith [hs.1]
  positivity

theorem slice_nonneg {t s : ℝ} :
    0 ≤ (Ioo 0 t).indicator (fun s : ℝ => 1 / ((1 + s) * t)) s := by
  refine indicator_nonneg (fun s hs => ?_) s
  have : 0 < 1 + s := by linarith [hs.1]
  have : 0 < t := lt_trans hs.1 hs.2
  positivity

theorem log_div_bound {t : ℝ} (ht : 0 < t) : ‖(1 / t) * Real.log (1 + t)‖ ≤ 1 := by
  have hl0 : 0 ≤ Real.log (1 + t) := Real.log_nonneg (by linarith)
  have hl1 : Real.log (1 + t) ≤ t := by
    have := Real.log_le_sub_one_of_pos (by linarith : (0:ℝ) < 1 + t); linarith
  rw [Real.norm_of_nonneg (by positivity), one_div_mul_eq_div, div_le_one ht]
  exact hl1

/-- Outer integrand: `t ↦ (1/t) ∫₀ᵗ ds/(1+s)` is integrable on `(0, z)`. -/
theorem outer_integrableOn (z : ℝ) :
    IntegrableOn (fun t : ℝ => (1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s))) (Ioo 0 z) := by
  have hcongr : EqOn (fun t : ℝ => (1 / t) * Real.log (1 + t))
      (fun t : ℝ => (1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s))) (Ioo 0 z) := by
    intro t ht; simp only; rw [inner_integral_eq_log ht.1.le]
  refine IntegrableOn.congr_fun ?_ hcongr measurableSet_Ioo
  refine Measure.integrableOn_of_bounded (M := 1) (by simp)
    ((by fun_prop : Measurable fun t : ℝ => (1 / t) * Real.log (1 + t)).aestronglyMeasurable) ?_
  refine (ae_restrict_iff' measurableSet_Ioo).2 (Filter.Eventually.of_forall (fun t ht => ?_))
  exact log_div_bound ht.1

theorem inner_eq (z t : ℝ) :
    ∫ s, (Ioo 0 z).indicator (fun t => (Ioo 0 t).indicator (fun s => 1 / ((1 + s) * t)) s) t =
      (Ioo 0 z).indicator (fun t => (1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s))) t := by
  by_cases ht : t ∈ Ioo (0:ℝ) z
  · simp only [indicator_of_mem ht]
    rw [MeasureTheory.integral_indicator measurableSet_Ioo, slice_integral ht.1]
  · simp only [indicator_of_notMem ht, MeasureTheory.integral_zero]

/-- **Integrability on the simplex.** For every real `z`, `(s, t) ↦ 1/((1+s) t)` is
Lebesgue-integrable on `{0 < s < t < z}`. -/
theorem integrableOn_simplex (z : ℝ) :
    IntegrableOn (fun p : ℝ × ℝ => 1 / ((1 + p.1) * p.2)) (simplex z) volume := by
  rw [← integrable_indicator_iff (measurableSet_simplex z)]
  rw [Measure.volume_eq_prod]
  have hmeas : AEStronglyMeasurable
      ((simplex z).indicator (fun p : ℝ × ℝ => 1 / ((1 + p.1) * p.2)))
      ((volume : Measure ℝ).prod volume) :=
    ((by fun_prop : Measurable fun p : ℝ × ℝ => 1 / ((1 + p.1) * p.2)).indicator
      (measurableSet_simplex z)).aestronglyMeasurable
  refine (integrable_prod_iff' hmeas).2 ⟨Filter.Eventually.of_forall (fun t => ?_), ?_⟩
  · simp only [indicator_simplex_eq]
    by_cases ht : t ∈ Ioo (0:ℝ) z
    · simp only [indicator_of_mem ht]
      exact (integrable_indicator_iff measurableSet_Ioo).2 (slice_integrableOn ht.1)
    · simp only [indicator_of_notMem ht]
      exact integrable_zero _ _ _
  · have : (fun t => ∫ s, ‖(simplex z).indicator (fun p : ℝ × ℝ => 1 / ((1 + p.1) * p.2)) (s, t)‖)
        = (Ioo 0 z).indicator (fun t => (1 / t) * (∫ s in (0:ℝ)..t, 1 / (1 + s))) := by
      funext t
      simp only [indicator_simplex_eq]
      rw [← inner_eq z t]
      refine integral_congr_ae (Filter.Eventually.of_forall (fun s => ?_))
      refine Real.norm_of_nonneg ?_
      by_cases ht : t ∈ Ioo (0:ℝ) z
      · simp only [indicator_of_mem ht]; exact slice_nonneg
      · simp only [indicator_of_notMem ht]; exact le_refl 0
    rw [this, integrable_indicator_iff measurableSet_Ioo]
    exact outer_integrableOn z

/-- **Fubini form of `prop:dilogarithm-heisenberg-simplex-integral` (analytic half).** For
`0 < z < 1`, the Lebesgue integral of `1/((1+s) t)` over the open simplex
`{0 < s < t < z}` equals `∑' n, (-1)^n z^(n+1)/(n+1)^2` `(= -Li₂(-z))`. -/
theorem setIntegral_simplex_eq_tsum {z : ℝ} (hz0 : 0 < z) (hz1 : z < 1) :
    ∫ p in simplex z, 1 / ((1 + p.1) * p.2) ∂volume =
      ∑' n : ℕ, (-1) ^ n * z ^ (n + 1) / (n + 1) ^ 2 := by
  rw [← iterated_integral_eq_tsum hz0 hz1, ← MeasureTheory.integral_indicator (measurableSet_simplex z)]
  have hint := (integrable_indicator_iff (measurableSet_simplex z)).2 (integrableOn_simplex z)
  rw [Measure.volume_eq_prod] at hint ⊢
  rw [integral_prod_symm _ hint]
  simp only [indicator_simplex_eq, inner_eq]
  rw [MeasureTheory.integral_indicator measurableSet_Ioo, intervalIntegral.integral_of_le hz0.le,
    integral_Ioc_eq_integral_Ioo]

end QOU.LiftingDescent.DilogSimplexIntegral

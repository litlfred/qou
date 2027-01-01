import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The Gaussian limit of an integral with a small parameter

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 laplace_limit
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **Laplace's limit with an error `O(t)` in the exponent.** If `φ(hu)/h² → a u²/2` with `a < 0` and `Re φ(x) ≤ −κx²` for `|x| ≤ η`, then
`t^{−1/2} ∫_{−η}^{η} e^{φ(x)/t + O(t)} dx → √(2π/(−a))`. -/
theorem laplace_limit {φ : ℝ → ℂ} {F : ℝ → ℝ → ℂ} {a κ η C T : ℝ} (ha : a < 0) (hκ : 0 < κ) (hη : 0 < η) (hT : 0 < T) (C0 : 0 ≤ C)
    (q : ∀ u : ℝ, Tendsto (fun h : ℝ => φ (h * u) / (h : ℂ) ^ 2) (𝓝[>] 0) (𝓝 (a * u ^ 2 / 2)))
    (le : ∀ x : ℝ, |x| ≤ η → (φ x).re ≤ -κ * x ^ 2)
    (cont : ∀ t, 0 < t → t ≤ T → ContinuousOn (F t) (Icc (-η) η))
    (hF : ∀ t, 0 < t → t ≤ T → ∀ x : ℝ, |x| ≤ η → ∃ ε : ℂ, ‖ε‖ ≤ C * t ∧ F t x = exp (φ x / t + ε)) :
    Tendsto (fun t : ℝ => ((√t)⁻¹ : ℂ) * ∫ x in (-η)..η, F t x) (𝓝[>] 0) (𝓝 (√(2 * Real.pi / -a) : ℝ)) := by
  obtain ⟨S, hS⟩ : ∃ S : ℝ → Set ℝ, ∀ t, S t = {y | |√t * y| ≤ η} := ⟨_, fun _ => rfl⟩
  have Sm : ∀ t, MeasurableSet (S t) := fun t => by rw [hS]; exact (isClosed_le (by fun_prop) continuous_const).measurableSet
  have ev : ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t ∧ t ≤ T := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds hT)] with b h1 h2 using ⟨h1, h2⟩
  have rt : Tendsto (fun t : ℝ => √t) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := Real.continuous_sqrt.tendsto 0
      rw [Real.sqrt_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht using Real.sqrt_pos.2 ht
  have main : Tendsto (fun t : ℝ => ∫ y, (S t).indicator (fun y => F t (√t * y)) y) (𝓝[>] 0)
      (𝓝 (∫ y : ℝ, ((Real.exp (-(-a / 2) * y ^ 2) : ℝ) : ℂ))) := by
    refine tendsto_integral_filter_of_dominated_convergence (fun y => Real.exp (C * T) * Real.exp (-κ * y ^ 2)) ?_ ?_
      ((integrable_exp_neg_mul_sq hκ).const_mul _) (Eventually.of_forall fun y => ?_)
    · filter_upwards [ev] with t ht
      refine (aestronglyMeasurable_indicator_iff (Sm t)).2 (ContinuousOn.aestronglyMeasurable ?_ (Sm t))
      refine (cont t ht.1 ht.2).comp (by fun_prop) fun y hy => ?_
      rw [hS] at hy
      exact abs_le.1 hy
    · filter_upwards [ev] with t ht
      refine Eventually.of_forall fun y => ?_
      by_cases hy : y ∈ S t
      · rw [indicator_of_mem hy]
        rw [hS] at hy
        obtain ⟨ε, e1, e2⟩ := hF t ht.1 ht.2 _ hy
        have l := le _ hy
        have r := (re_le_norm ε).trans (e1.trans (mul_le_mul_of_nonneg_left ht.2 C0))
        rw [mul_pow, Real.sq_sqrt ht.1.le] at l
        rw [e2, norm_exp, ← Real.exp_add, Real.exp_le_exp, add_re, div_ofReal_re]
        have : (φ (√t * y)).re / t ≤ -κ * y ^ 2 := by
          rw [div_le_iff₀ ht.1]; linarith
        linarith
      · rw [indicator_of_notMem hy, norm_zero]; positivity
    · have k := (q y).comp rt
      have z : Tendsto (fun t : ℝ => C * t) (𝓝[>] 0) (𝓝 0) := by
        have : Continuous fun t : ℝ => C * t := by fun_prop
        simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
      have small : ∀ᶠ t : ℝ in 𝓝[>] 0, |√t * y| ≤ η := by
        have : Tendsto (fun t : ℝ => |√t * y|) (𝓝[>] 0) (𝓝 0) := by
          have c : Continuous fun t : ℝ => |√t * y| := by fun_prop
          simpa using (c.tendsto 0).mono_left nhdsWithin_le_nhds
        exact (this.eventually (gt_mem_nhds hη)).mono fun t h => h.le
      -- the logarithm of the integrand
      obtain ⟨e, he⟩ : ∃ e : ℝ → ℂ, ∀ t, 0 < t → t ≤ T → |√t * y| ≤ η → ‖e t‖ ≤ C * t ∧ F t (√t * y) = exp (φ (√t * y) / t + e t) := by
        have : ∀ t, ∃ ε : ℂ, 0 < t → t ≤ T → |√t * y| ≤ η → ‖ε‖ ≤ C * t ∧ F t (√t * y) = exp (φ (√t * y) / t + ε) := fun t => by
          by_cases h : 0 < t ∧ t ≤ T ∧ |√t * y| ≤ η
          · obtain ⟨ε, h1⟩ := hF t h.1 h.2.1 _ h.2.2
            exact ⟨ε, fun _ _ _ => h1⟩
          · exact ⟨0, fun a b c => absurd ⟨a, b, c⟩ h⟩
        choose e he using this
        exact ⟨e, he⟩
      have e0 : Tendsto e (𝓝[>] 0) (𝓝 0) := squeeze_zero_norm' (by filter_upwards [ev, small] with t h1 h2 using (he t h1.1 h1.2 h2).1) z
      have fin := (continuous_exp.tendsto _).comp (k.add e0)
      have v : exp (a * (y : ℂ) ^ 2 / 2 + 0) = ((Real.exp (-(-a / 2) * y ^ 2) : ℝ) : ℂ) := by
        push_cast; congr 1; ring
      rw [v] at fin
      refine fin.congr' ?_
      filter_upwards [ev, small] with t h1 h2
      rw [indicator_of_mem (by rw [hS]; exact h2), (he t h1.1 h1.2 h2).2, Function.comp_apply, Function.comp_apply, ← ofReal_pow,
        Real.sq_sqrt h1.1.le]
  rw [integral_complex_ofReal, integral_gaussian, show Real.pi / (-a / 2) = 2 * Real.pi / -a by rw [div_div_eq_mul_div, mul_comm]] at main
  refine main.congr' ?_
  filter_upwards [ev] with t ht
  have s0 : 0 < √t := Real.sqrt_pos.2 ht.1
  have e : S t = Icc (-(η / √t)) (η / √t) := by
    ext y
    rw [hS, mem_setOf_eq, mem_Icc, ← abs_le, abs_mul, abs_of_pos s0, le_div_iff₀ s0, mul_comm]
  rw [integral_indicator (Sm t), e, integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by have := div_pos hη s0; linarith),
    intervalIntegral.integral_comp_mul_left _ s0.ne', real_smul, mul_neg, mul_div_cancel₀ _ s0.ne', ofReal_inv]

end Complex.StateAxis

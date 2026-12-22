/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

/-!
# A measure is determined by moments of size `k!`

Two probability measures on `ℝ` with the same moments, whose absolute moments satisfy
`∫ |s|ᵏ ≤ k!`, are equal.

The bound makes `∫ e^{t|s|}` finite for `|t| < 1`, so the complex moment generating functions are
analytic in the strip `|Re z| < 1`. Their derivatives at `0` are the moments, so the two functions agree
near `0`, hence in the strip, hence on the imaginary axis, where they are the characteristic functions.

Archimedean step: T3 `ext_of_integral_pow_eq`

-- Ref: [billingsley1995]
-/

set_option autoImplicit false

namespace MeasureTheory.Measure

open Filter Topology Set ProbabilityTheory Complex

/-- **Determinacy from factorial growth of the moments.** -/
theorem ext_of_integral_pow_eq {μ ν : Measure ℝ} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hμi : ∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) μ)
    (hνi : ∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) ν)
    (hμ : ∀ k : ℕ, ∫ s, |s| ^ k ∂μ ≤ k.factorial) (hν : ∀ k : ℕ, ∫ s, |s| ^ k ∂ν ≤ k.factorial)
    (h : ∀ k : ℕ, ∫ s, s ^ k ∂μ = ∫ s, s ^ k ∂ν) : μ = ν := by
  -- exponential integrability
  have hexp : ∀ (ρ : Measure ℝ) [IsProbabilityMeasure ρ], (∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) ρ) →
      (∀ k : ℕ, ∫ s, |s| ^ k ∂ρ ≤ k.factorial) → Ioo (-1 : ℝ) 1 ⊆ interior (integrableExpSet id ρ) := by
    intro ρ _ hi hb
    refine interior_maximal (fun t ht => ?_) isOpen_Ioo
    have ht' : |t| < 1 := abs_lt.mpr ht
    have hnn : ∀ (k : ℕ) (s : ℝ), 0 ≤ (|t| * |s|) ^ k / k.factorial := fun k s => by positivity
    have hterm : ∀ k : ℕ, ∫⁻ s, ENNReal.ofReal ((|t| * |s|) ^ k / k.factorial) ∂ρ ≤
        ENNReal.ofReal (|t| ^ k) := by
      intro k
      have hik : Integrable (fun s : ℝ => (|t| * |s|) ^ k / k.factorial) ρ := by
        have := ((hi k).abs.const_mul (|t| ^ k)).div_const (k.factorial : ℝ)
        simpa only [abs_pow, mul_pow] using this
      rw [← ofReal_integral_eq_lintegral_ofReal hik (Eventually.of_forall (hnn k))]
      refine ENNReal.ofReal_le_ofReal ?_
      simp only [mul_pow]
      rw [integral_div, integral_const_mul, div_le_iff₀ (by positivity)]
      exact mul_le_mul_of_nonneg_left (hb k) (by positivity)
    have hfin : ∫⁻ s, ENNReal.ofReal (Real.exp (|t| * |s|)) ∂ρ < ⊤ := by
      have hsum : ∀ s : ℝ, ENNReal.ofReal (Real.exp (|t| * |s|)) =
          ∑' k : ℕ, ENNReal.ofReal ((|t| * |s|) ^ k / k.factorial) := fun s => by
        rw [← ENNReal.ofReal_tsum_of_nonneg (fun k => hnn k s) (Real.summable_pow_div_factorial _),
          Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum_div]
      simp only [hsum]
      rw [lintegral_tsum fun k => by fun_prop]
      refine (ENNReal.tsum_le_tsum hterm).trans_lt ?_
      rw [← ENNReal.ofReal_tsum_of_nonneg (fun k => by positivity)
        (summable_geometric_of_lt_one (abs_nonneg t) ht')]
      exact ENNReal.ofReal_lt_top
    have hI : Integrable (fun s : ℝ => Real.exp (|t| * |s|)) ρ :=
      ⟨by fun_prop, by
        rwa [hasFiniteIntegral_iff_ofReal (Eventually.of_forall fun s => (Real.exp_pos _).le)]⟩
    refine hI.mono' (by fun_prop) (Eventually.of_forall fun s => ?_)
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact Real.exp_le_exp.mpr ((le_abs_self _).trans (abs_mul _ _).le)
  -- the two transforms agree in the strip
  let U : Set ℂ := {z | z.re ∈ Ioo (-1 : ℝ) 1}
  have hUc : IsPreconnected U := ((convex_Ioo (-1 : ℝ) 1).is_linear_preimage
    Complex.reCLM.isLinear).isPreconnected
  have h0U : (0 : ℂ) ∈ U := by simp [U]
  have hAμ : AnalyticOnNhd ℂ (complexMGF id μ) U := analyticOnNhd_complexMGF.mono fun z hz =>
    hexp μ hμi hμ hz
  have hAν : AnalyticOnNhd ℂ (complexMGF id ν) U := analyticOnNhd_complexMGF.mono fun z hz =>
    hexp ν hνi hν hz
  have hder : ∀ n : ℕ, iteratedDeriv n (complexMGF id μ) 0 = iteratedDeriv n (complexMGF id ν) 0 := by
    intro n
    rw [iteratedDeriv_complexMGF (hexp μ hμi hμ h0U), iteratedDeriv_complexMGF (hexp ν hνi hν h0U)]
    have : ∀ ρ : Measure ℝ, ∫ s, ((id s : ℝ) : ℂ) ^ n * cexp (0 * (id s : ℝ)) ∂ρ =
        ((∫ s, s ^ n ∂ρ : ℝ) : ℂ) := fun ρ => by
      rw [← integral_complex_ofReal]
      congr 1 with s
      simp
    rw [this, this, h n]
  have hev : complexMGF id μ =ᶠ[𝓝 0] complexMGF id ν := by
    have h₁ := (hAμ 0 h0U).hasFPowerSeriesAt
    have h₂ := (hAν 0 h0U).hasFPowerSeriesAt
    simp only [hder] at h₁
    obtain ⟨r, hr⟩ := h₁.sub h₂
    replace hr : HasFPowerSeriesOnBall (complexMGF id μ - complexMGF id ν) (0 : FormalMultilinearSeries ℂ ℂ ℂ) 0 r := by
      convert hr using 1
      exact (_root_.sub_self _).symm
    exact hr.eventually_eq_zero.mono fun z hz => sub_eq_zero.mp hz
  have heq := hAμ.eqOn_of_preconnected_of_eventuallyEq hAν hUc h0U hev
  refine Measure.ext_of_charFun (funext fun t => ?_)
  rw [← complexMGF_id_mul_I, ← complexMGF_id_mul_I]
  exact heq (by simp [U])

end MeasureTheory.Measure

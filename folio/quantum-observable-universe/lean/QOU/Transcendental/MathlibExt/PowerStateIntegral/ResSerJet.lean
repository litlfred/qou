import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResCoefJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.HasSumJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerMajorant

/-!
# The Taylor coefficients of the series of residues

One step of `PowerStateIntegral.lean`.

Differentiate term by term.

Archimedean step: T3 resSer_jet
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The value and the first two Taylor coefficients in `x` of `resSer a q X (eˣ)` are `jetZero`, `jetOne` and `jetTwo`.
The three series converge, with bounds that are uniform for `|q| ≤ q₁ < 1` and bounded `X`. -/
theorem resSer_jet {a : ℕ} (ha : a ≠ 0) {q₁ : ℝ} (hq₁ : q₁ < 1) (R : ℝ) : ∃ u : ℕ → ℝ, Summable u ∧
    ∀ q X : ℂ, ‖q‖ ≤ q₁ → ‖X‖ ≤ R →
      AnalyticAt ℂ (fun x => resSer a q X (exp x)) 0 ∧
      resSer a q X 1 = jetZero a q X ∧ deriv (fun x => resSer a q X (exp x)) 0 = jetOne a q X ∧
      coef2 (fun x => resSer a q X (exp x)) = jetTwo a q X ∧
      ∀ m, ‖X ^ m * resCoef a q 1 m‖ ≤ u m ∧ ‖X ^ m * (resCoef a q 1 m * resLog a q m)‖ ≤ u m ∧
        ‖X ^ m * (resCoef a q 1 m * ((resLog a q m ^ 2 + 3 * lamTwo q m) / 2))‖ ≤ u m := by
  obtain ⟨r, r0, nz, maj⟩ := resSer_majorant ha hq₁
  obtain ⟨u, hu, hb⟩ := maj R
  have ev : ∀ᶠ x in 𝓝 (0 : ℂ), exp x ∈ Metric.ball (1 : ℂ) r :=
    (continuous_exp.continuousAt (x := (0 : ℂ))).eventually_mem (by rw [exp_zero]; exact Metric.ball_mem_nhds _ r0)
  obtain ⟨δ, δ0, hδ⟩ := Metric.eventually_nhds_iff_ball.1 ev
  refine ⟨fun m => u m * (1 + 2 / δ + 8 / δ ^ 2), hu.mul_right _, fun q X hq hX => ?_⟩
  have q1 := hq.trans_lt hq₁
  have df : ∀ m, DifferentiableOn ℂ (fun x => X ^ m * resCoef a q (exp x) m) (Metric.ball 0 δ) := by
    intro m
    refine DifferentiableOn.const_mul ?_ _
    unfold resCoef
    refine DifferentiableOn.fun_finset_prod fun j _ => ?_
    exact DifferentiableOn.div (by fun_prop) (by fun_prop) fun x hx => pow_ne_zero 3 (nz q hq _ (hδ x hx) j)
  have bf : ∀ m, ∀ x ∈ Metric.ball (0 : ℂ) δ, ‖X ^ m * resCoef a q (exp x) m‖ ≤ u m := fun m x hx =>
    hb q X _ hq hX (hδ x hx) m
  obtain ⟨h1, h2, h3⟩ := hasSum_jet δ0 hu df bf
  have j1 : ∀ m, deriv (fun x => X ^ m * resCoef a q (exp x) m) 0 = X ^ m * (resCoef a q 1 m * resLog a q m) := fun m => by
    obtain ⟨c0, c1, -⟩ := resCoef_jet a q1 m
    rw [deriv_const_mul _ c0.differentiableAt, c1]
  have j2 : ∀ m, coef2 (fun x => X ^ m * resCoef a q (exp x) m) =
      X ^ m * (resCoef a q 1 m * ((resLog a q m ^ 2 + 3 * lamTwo q m) / 2)) := fun m => by
    obtain ⟨c0, -, c2⟩ := resCoef_jet a q1 m
    rw [coef2_mul analyticAt_const c0, c2]; simp [coef2]
  simp only [j1] at h1 h3
  simp only [j2] at h2 h3
  have p1 : 0 ≤ 2 / δ := by positivity
  have p2 : 0 ≤ 8 / δ ^ 2 := by positivity
  refine ⟨?_, rfl, h1.tsum_eq.symm, h2.tsum_eq.symm, fun m => ?_⟩
  · exact DifferentiableOn.analyticAt (s := Metric.ball 0 δ)
      (differentiableOn_tsum_of_summable_norm hu df Metric.isOpen_ball bf) (Metric.ball_mem_nhds _ δ0)
  · have b0 := bf m 0 (Metric.mem_ball_self δ0)
    rw [exp_zero] at b0
    have u0 := (norm_nonneg _).trans b0
    have v1 := mul_nonneg u0 p1
    have v2 := mul_nonneg u0 p2
    obtain ⟨h4, h5⟩ := h3 m
    refine ⟨by linarith, h4.trans ?_, h5.trans ?_⟩
    · rw [show 2 * u m / δ = u m * (2 / δ) by ring]; linarith
    · rw [show 8 * u m / δ ^ 2 = u m * (8 / δ ^ 2) by ring]; linarith

end Complex.Faddeev

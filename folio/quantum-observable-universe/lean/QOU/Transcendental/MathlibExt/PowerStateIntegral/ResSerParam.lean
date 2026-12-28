import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerMajorant
import QOU.Transcendental.MathlibExt.AnalyticIntegral
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The series is analytic in all parameters

One step of `PowerStateIntegral.lean`.

A sum over the integers is an integral for the counting measure.

Archimedean step: T3 resSer_comp_analyticAt
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- `resSer` composed with analytic functions, near `z = 1`. -/
theorem resSer_comp_analyticAt {a : ℕ} (ha : a ≠ 0) {q X z : ℂ × ℂ → ℂ} {p₀ : ℂ × ℂ} (hq : AnalyticAt ℂ q p₀)
    (hX : AnalyticAt ℂ X p₀) (hz : AnalyticAt ℂ z p₀) (q1 : ‖q p₀‖ < 1) (z1 : z p₀ = 1) :
    AnalyticAt ℂ (fun p => resSer a (q p) (X p) (z p)) p₀ := by
  obtain ⟨q₁, h1, h2⟩ := exists_between q1
  obtain ⟨r, r0, nz, maj⟩ := resSer_majorant ha h2
  obtain ⟨u, hu, hb⟩ := maj (‖X p₀‖ + 1)
  have E1 : ∀ᶠ p in 𝓝 p₀, ‖q p‖ ≤ q₁ :=
    (hq.continuousAt.norm.eventually (gt_mem_nhds h1)).mono fun _ h => le_of_lt h
  have E2 : ∀ᶠ p in 𝓝 p₀, ‖X p‖ ≤ ‖X p₀‖ + 1 :=
    (hX.continuousAt.norm.eventually (gt_mem_nhds (lt_add_one _))).mono fun _ h => le_of_lt h
  have E3 : ∀ᶠ p in 𝓝 p₀, z p ∈ Metric.ball (1 : ℂ) r :=
    hz.continuousAt.eventually (by rw [z1]; exact Metric.ball_mem_nhds _ r0)
  have B : ∀ᶠ p in 𝓝 p₀, ∀ m, ‖X p ^ m * resCoef a (q p) (z p) m‖ ≤ u m := by
    filter_upwards [E1, E2, E3] with p e1 e2 e3 using hb _ _ _ e1 e2 e3
  have key := analyticAt_integral (μ := Measure.count) (F := fun p (m : ℕ) => X p ^ m * resCoef a (q p) (z p) m)
    (Eventually.of_forall fun _ => (measurable_of_countable _).aestronglyMeasurable) (by
      filter_upwards [E1, E3, hq.eventually_analyticAt, hX.eventually_analyticAt, hz.eventually_analyticAt]
        with p e1 e3 aq aX az m
      refine (aX.fun_pow m).fun_mul ?_
      unfold resCoef
      refine Finset.analyticAt_fun_prod _ fun j _ => ?_
      exact ((az.fun_neg.fun_pow a).fun_mul (aq.fun_pow _)).fun_div
        ((analyticAt_const.fun_sub ((aq.fun_pow _).fun_mul az)).fun_pow 3) (pow_ne_zero 3 (nz _ e1 _ e3 j))) B
    (integrable_count_iff.2 hu.norm)
  refine key.congr ?_
  filter_upwards [B] with p hp
  have s : Summable fun m => X p ^ m * resCoef a (q p) (z p) m := hu.of_norm_bounded hp
  rw [integral_countable' (integrable_count_iff.2 s.norm)]
  simp [resSer, Measure.real]

end Complex.Faddeev

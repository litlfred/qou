/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Tactic

/-!
# Euler's integral for `Γ` along a ray

For `Re a > 0` and `Re r > 0`, `∫₀^∞ t^{a-1} e^{-rt} dt = r^{-a} Γ(a)`. Mathlib has this for real `r`. Both
sides are holomorphic in `r` on the right half-plane and agree at real `r`, so they agree everywhere.

Archimedean step: T3 `integral_cpow_mul_exp_neg_mul_of_re_pos`
-/

set_option autoImplicit false

namespace Complex

open MeasureTheory Set Filter Topology

/-- **Euler's integral along a ray.** `∫₀^∞ t^{a-1} e^{-rt} dt = r^{-a} Γ(a)` for `Re a, Re r > 0`. -/
theorem integral_cpow_mul_exp_neg_mul_of_re_pos {a r : ℂ} (ha : 0 < a.re) (hr : 0 < r.re) :
    ∫ t : ℝ in Ioi 0, (t : ℂ) ^ (a - 1) * exp (-(r * t)) = r ^ (-a) * Gamma a := by
  -- the integrand, its norm, and an integrable majorant
  have hnorm : ∀ (a r : ℂ) {t : ℝ}, 0 < t →
      ‖(t : ℂ) ^ (a - 1) * exp (-(r * t))‖ = t ^ (a.re - 1) * Real.exp (-(r.re * t)) := by
    intro a r t ht
    rw [norm_mul, norm_cpow_eq_rpow_re_of_pos ht, norm_exp]
    simp
  have hmaj : ∀ {σ c : ℝ}, 0 < σ → 0 < c →
      IntegrableOn (fun t : ℝ => t ^ (σ - 1) * Real.exp (-(c * t))) (Ioi 0) := by
    intro σ c hσ hc
    have h := Real.GammaIntegral_convergent hσ
    have h2 := (integrableOn_Ioi_comp_mul_left_iff (fun x => Real.exp (-x) * x ^ (σ - 1)) 0 hc).2
      (by simpa using h)
    refine IntegrableOn.congr_fun (h2.const_mul (c ^ (1 - σ))) (fun t ht => ?_) measurableSet_Ioi
    have ht : 0 < t := ht
    rw [Real.mul_rpow hc.le ht.le]
    have : c ^ (1 - σ) * c ^ (σ - 1) = 1 := by rw [← Real.rpow_add hc]; simp
    linear_combination (t ^ (σ - 1) * Real.exp (-(c * t))) * this
  have hmeas : ∀ a r : ℂ, AEStronglyMeasurable (fun t : ℝ => (t : ℂ) ^ (a - 1) * exp (-(r * t)))
      (volume.restrict (Ioi 0)) := by
    intro a r
    refine ContinuousOn.aestronglyMeasurable (fun t ht => ?_) measurableSet_Ioi
    refine ContinuousAt.continuousWithinAt (ContinuousAt.mul ?_ (by fun_prop))
    exact continuousAt_ofReal_cpow_const _ _ (Or.inr (ne_of_gt ht))
  -- both sides are holomorphic in `r` on the right half-plane
  have hdiff : DifferentiableOn ℂ
      (fun r : ℂ => ∫ t : ℝ in Ioi 0, (t : ℂ) ^ (a - 1) * exp (-(r * t))) {r | 0 < r.re} := by
    intro r hr
    have hr : 0 < r.re := hr
    have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (𝕜 := ℂ)
      (μ := volume.restrict (Ioi (0 : ℝ))) (x₀ := r) (s := Metric.ball r (r.re / 2))
      (F := fun r (t : ℝ) => (t : ℂ) ^ (a - 1) * exp (-(r * t)))
      (F' := fun r (t : ℝ) => -((t : ℂ) ^ (a + 1 - 1) * exp (-(r * t))))
      (bound := fun t : ℝ => t ^ (a.re + 1 - 1) * Real.exp (-(r.re / 2 * t)))
      (Metric.ball_mem_nhds r (by positivity)) (Eventually.of_forall fun x => hmeas a x)
      ((hmaj ha hr).mono' (hmeas a r) ((ae_restrict_iff' measurableSet_Ioi).2
        (ae_of_all _ fun t ht => (hnorm a r ht).le))) (hmeas (a + 1) r).neg
      ?_ (hmaj (by linarith) (by positivity)) ?_
    · exact key.2.differentiableAt.differentiableWithinAt
    · refine (ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun t ht x hx => ?_)
      have ht : 0 < t := ht
      rw [norm_neg, hnorm _ _ ht]
      have h1 : |(x - r).re| < r.re / 2 := (abs_re_le_norm _).trans_lt (by simpa [dist_eq] using hx)
      have h2 := (abs_lt.1 h1).1
      simp only [sub_re] at h2
      simp only [add_re, one_re]
      gcongr
      linarith
    · refine (ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun t ht x _ => ?_)
      have ht : 0 < t := ht
      have h1 : HasDerivAt (fun x : ℂ => exp (-(x * t))) (exp (-(x * t)) * -(1 * t)) x :=
        ((hasDerivAt_id x).mul_const (t : ℂ)).neg.cexp
      convert h1.const_mul ((t : ℂ) ^ (a - 1)) using 1
      have h0 : (t : ℂ) ≠ 0 := ofReal_ne_zero.2 ht.ne'
      have : (t : ℂ) ^ (a + 1 - 1) = (t : ℂ) ^ (a - 1) * t := by
        rw [show a + 1 - 1 = (a - 1) + 1 by ring, cpow_add _ _ h0, cpow_one]
      show -((t : ℂ) ^ (a + 1 - 1) * exp (-(x * t))) = _
      rw [this]; ring
  have ho : IsOpen {r : ℂ | 0 < r.re} := isOpen_lt continuous_const continuous_re
  have hc : IsPreconnected {r : ℂ | 0 < r.re} := (convex_halfSpace_gt (IsLinearMap.mk add_re (fun c x => by simp)) 0).isPreconnected
  have h1 := hdiff.analyticOnNhd ho
  have h2 : DifferentiableOn ℂ (fun r : ℂ => r ^ (-a) * Gamma a) {r | 0 < r.re} := by
    intro r hr
    exact ((differentiableAt_id.cpow_const (Or.inl hr)).mul_const _).differentiableWithinAt
  refine h1.eqOn_of_preconnected_of_frequently_eq (h2.analyticOnNhd ho) hc
    (z₀ := 1) (by simp) ?_ hr
  have hreal : ∀ x : ℝ, 0 < x → (∫ t : ℝ in Ioi 0, (t : ℂ) ^ (a - 1) * exp (-((x : ℂ) * t)))
      = (x : ℂ) ^ (-a) * Gamma a := by
    intro x hx
    rw [integral_cpow_mul_exp_neg_mul_Ioi ha hx, one_div, inv_cpow _ _ (by
      rw [arg_ofReal_of_nonneg hx.le]; exact Real.pi_pos.ne), cpow_neg]
  have ht : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[≠] 1) (𝓝[≠] 1) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · exact (continuous_ofReal.tendsto' 1 1 (by simp)).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx
      simpa using hx
  refine ht.frequently (Eventually.frequently ?_)
  filter_upwards [nhdsWithin_le_nhds (lt_mem_nhds (zero_lt_one' ℝ))] with x hx using hreal x hx

end Complex

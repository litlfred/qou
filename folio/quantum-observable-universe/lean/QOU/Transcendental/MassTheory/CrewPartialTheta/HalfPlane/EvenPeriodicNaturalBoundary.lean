import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane.EvenPeriodicAnalyticRight

/-!
# Resurgence of partial theta series: the right half-plane: `EvenPeriodic.natural_boundary`

A step of `HalfPlane`.

Archimedean step: T2 EvenPeriodic.natural_boundary
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **The imaginary axis is the natural boundary.** -/
theorem EvenPeriodic.natural_boundary (h : EvenPeriodic N g) (hg : ∃ n : ℕ, g n ≠ 0) {b : ℕ}
    (hb : 0 < b) {x₀ : ℂ} (hx₀ : x₀.re = 0) {E : ℂ → ℂ} (hE : AnalyticAt ℂ E x₀) :
    ¬ ∀ᶠ x in 𝓝 x₀, 0 < x.re → E x = partialTheta g (toUpper b x) := by
  intro hEq
  have hbr : (0 : ℝ) < b := by exact_mod_cast hb
  have hπ := Real.pi_pos
  have h1 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have h3 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  -- a nearby point other than `0`
  have hx : x₀ = x₀.im * I := by apply Complex.ext <;> simp [hx₀]
  have h2 : ∀ᶠ y : ℝ in 𝓝 x₀.im, AnalyticAt ℂ E (y * I) ∧
      ∀ᶠ x in 𝓝 (y * I : ℂ), 0 < x.re → E x = partialTheta g (toUpper b x) := by
    have hc : Continuous fun y : ℝ => (y * I : ℂ) := by fun_prop
    have := hc.tendsto x₀.im
    rw [← hx] at this
    exact this.eventually (hE.eventually_analyticAt.and hEq.eventually_nhds)
  obtain ⟨U, hU, hUo, hxU⟩ := mem_nhds_iff.1 h2
  obtain ⟨y, hy, hy0⟩ := ((dense_compl_singleton (0 : ℝ)).inter_open_nonempty U hUo ⟨_, hxU⟩)
  obtain ⟨hE', hEq'⟩ := hU hy
  have hy0' : y ≠ 0 := hy0
  have hyc : (y : ℂ) ≠ 0 := by exact_mod_cast hy0'
  -- in the upper half-plane
  set r : ℝ := 1 / (2 * π * b * y) with hr
  have hr0 : r ≠ 0 := by rw [hr]; positivity
  have hrc : (r : ℂ) ≠ 0 := by exact_mod_cast hr0
  have e1 : I / (2 * π * b * r) = (y * I : ℂ) := by
    rw [hr]; push_cast; field_simp
  have hback : ContinuousAt (fun w : ℂ => I / (2 * π * b * w)) (r : ℂ) :=
    continuousAt_const.div (by fun_prop) (by simp [h1, h3, hrc])
  have hbackA : AnalyticAt ℂ (fun w : ℂ => I / (2 * π * b * w)) (r : ℂ) :=
    analyticAt_const.div (analyticAt_const.mul analyticAt_id) (by simp [h1, h3, hrc])
  refine h.not_analytic hg r (E := fun w => E (I / (2 * π * b * w)))
    (AnalyticAt.comp (g := E) (by rw [e1]; exact hE') hbackA) ?_
  have t1 : Tendsto (fun w : ℂ => I / (2 * π * b * w)) (𝓝 (r : ℂ)) (𝓝 (y * I : ℂ)) := by
    have := hback.tendsto; rwa [e1] at this
  filter_upwards [t1.eventually hEq'] with w h4 h5
  have h6 : toUpper b (I / (2 * π * b * w)) = w := by
    have : (fun w : ℂ => I / (2 * π * b * w)) = toUpper b := rfl
    exact toUpper_involutive hb w
  rw [h4 ?_, h6]
  have e2 : I / (2 * π * b * w) = ((2 * π * b)⁻¹ : ℝ) * (I * w⁻¹) := toUpper_eq b w
  have hw : 0 < ‖w‖ := norm_pos_iff.2 fun h => by simp [h] at h5
  rw [e2, re_ofReal_mul, I_mul_re, inv_im, normSq_eq_norm_sq, neg_div, neg_neg]
  positivity

end MathlibExt.PartialTheta

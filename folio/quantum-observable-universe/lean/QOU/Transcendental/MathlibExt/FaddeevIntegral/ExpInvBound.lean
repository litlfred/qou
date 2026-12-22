/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousContour
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowNe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormInvExpSubOneLe

/-!
# On an admissible line `|1/(e^{at}-1)| ≤ κ min(1, e^{-Re(a) x})`, uniformly in `a`

Archimedean step: T3 `expInv_bound`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a b : ℂ}

/-- On an admissible line `|1/(e^{at}-1)| ≤ κ min(1, e^{-Re(a) x})`, uniformly in `a`. -/
theorem expInv_bound {c : ℝ} {a₀ : ℂ} (h : LineBelow c a₀) :
    ∃ κ > 0, ∀ᶠ a in 𝓝 a₀, ∀ x : ℝ, ‖expInv a (contour c x)‖ ≤ κ ∧ ‖expInv a (contour c x)‖ ≤ κ * Real.exp (-(a.re * x)) := by
  obtain ⟨r, hr, hrG⟩ := nhds_basis_closedBall.mem_iff.1 h.eventually
  have hc := h.1
  -- uniform bounds on the closed ball
  obtain ⟨m, hm, hmr⟩ : ∃ m > 0, ∀ a ∈ closedBall a₀ r, m ≤ a.re := by
    obtain ⟨a₁, h1, h2⟩ := (isCompact_closedBall a₀ r).exists_isMinOn ⟨a₀, mem_closedBall_self hr.le⟩
      continuous_re.continuousOn
    exact ⟨a₁.re, (hrG h1).2.1, fun a ha => h2 ha⟩
  obtain ⟨M, hM⟩ : ∃ M, ∀ a ∈ closedBall a₀ r, ‖a‖ ≤ M :=
    (isCompact_closedBall a₀ r).exists_bound_of_continuousOn continuous_id.continuousOn
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM a₀ (mem_closedBall_self hr.le))
  set R : ℝ := (1 + c * M) / m with hR
  have hR0 : 0 < R := by positivity
  obtain ⟨C, hC⟩ := ((isCompact_closedBall a₀ r).prod (isCompact_Icc (a := -R) (b := R))).exists_bound_of_continuousOn
    (f := fun p : ℂ × ℝ => expInv p.1 (contour c p.2)) (by
      unfold expInv
      refine ContinuousOn.inv₀ (Continuous.continuousOn (by have := continuous_contour c; fun_prop)) ?_
      rintro ⟨a, x⟩ ⟨ha, -⟩
      exact (hrG ha).ne x)
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC (a₀, 0) ⟨mem_closedBall_self hr.le, by constructor <;> simp [hR0.le]⟩)
  refine ⟨C * Real.exp (M * R) + 2 * Real.exp (c * M) + C + 2, by positivity, ?_⟩
  filter_upwards [closedBall_mem_nhds a₀ hr] with a ha x
  have hare : |a.re| ≤ M := (abs_re_le_norm a).trans (hM a ha)
  have haim : |a.im| ≤ M := (abs_im_le_norm a).trans (hM a ha)
  have hex := Real.exp_pos (-(a.re * x))
  have e1 := Real.exp_pos (M * R)
  have e2 := Real.exp_pos (c * M)
  rcases le_or_gt |x| R with hx | hx
  · have h1 := hC (a, x) ⟨ha, abs_le.1 hx⟩
    refine ⟨h1.trans (by nlinarith), h1.trans ?_⟩
    have : 1 ≤ Real.exp (M * R) * Real.exp (-(a.re * x)) := by
      rw [← Real.exp_add]
      refine Real.one_le_exp ?_
      have : |a.re * x| ≤ M * R := by rw [abs_mul]; gcongr
      linarith [le_abs_self (a.re * x)]
    calc C ≤ C * (Real.exp (M * R) * Real.exp (-(a.re * x))) := le_mul_of_one_le_right hC0 this
      _ ≤ _ := by nlinarith [mul_nonneg hC0 hex.le, mul_pos e2 hex]
  · have hb : |a.im * c| ≤ c * M := by rw [abs_mul, abs_of_pos hc]; nlinarith
    have h1 : 1 ≤ |(a * contour c x).re| := by
      rw [re_mul_contour]
      have h2 : m * R ≤ |a.re * x| := by
        rw [abs_mul]; exact mul_le_mul ((hmr a ha).trans (le_abs_self _)) hx.le hR0.le (abs_nonneg _)
      have h3 : m * R = 1 + c * M := by rw [hR]; field_simp
      have := abs_sub_abs_le_abs_sub (a.re * x) (a.im * c)
      linarith
    obtain ⟨h2, h3⟩ := norm_inv_exp_sub_one_le h1
    refine ⟨h2.trans (by nlinarith), h3.trans ?_⟩
    rw [re_mul_contour]
    have : Real.exp (-(a.re * x - a.im * c)) ≤ Real.exp (c * M) * Real.exp (-(a.re * x)) := by
      rw [← Real.exp_add]; exact Real.exp_le_exp.2 (by linarith [le_abs_self (a.im * c)])
    nlinarith [mul_nonneg hC0 hex.le, mul_pos e1 hex, mul_nonneg hC0 (mul_pos e1 hex).le]

end Complex.Faddeev

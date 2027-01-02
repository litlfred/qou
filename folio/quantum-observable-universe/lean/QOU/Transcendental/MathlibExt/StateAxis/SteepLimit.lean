import QOU.Transcendental.MathlibExt.StateAxis.KernelExact
import QOU.Transcendental.MathlibExt.StateAxis.QuadraticFall
import QOU.Transcendental.MathlibExt.StateAxis.LaplaceLimit
import QOU.Transcendental.MathlibExt.StateAxis.AxisDiffShift

/-!
# The integral along the steepest direction

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 steep_limit
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **The Gaussian limit at a critical point above the real axis.** For `b² = it`, `t → 0+`, the integral of the integrand over a short horizontal
segment through the critical point `r` is `√t e^{phase(r)/t + iπ(A/2+m)}` times a quantity with limit `√(2π/(−a))`, where `a < 0` is the second
derivative. -/
theorem steep_limit {A D : ℕ} (hAD : A + D = 3) (m : ℝ) {r : ℂ} {a : ℝ} (hr : 0 < r.im) (hr' : r.re < 0) (ha : a < 0)
    (h2 : HasDerivAt (upperDer A m) a r) (h0 : upperDer A m r = 0) {b : ℝ → ℂ} (hb : ∀ t, 0 < t → 0 < (b t).re ∧ b t ^ 2 = t * I) :
    ∃ η₀ > 0, (∀ x : ℝ, |x| ≤ η₀ → (phase A m (r + x) - phase A m r).re ≤ -(-a / 4) * x ^ 2) ∧ ∀ η : ℝ, 0 < η → η ≤ η₀ →
      Tendsto (fun t : ℝ => ((√t)⁻¹ : ℂ) * (exp (-(phase A m r / t + Real.pi * I * (A / 2 + m))) *
        ∫ x in (-η)..η, powKernel A D (b t) (m / b t) ((1 + b t ^ 2 + (r + x)) / (2 * b t)))) (𝓝[>] 0)
        (𝓝 (√(2 * Real.pi / -a) : ℝ)) := by
  have pi := Real.pi_pos
  obtain ⟨η₁, η1, fall⟩ := quadratic_fall A m hr ha h2 h0
  obtain ⟨C, C0, hC⟩ := kernel_exact hAD m hr
  refine ⟨min η₁ (-r.re), lt_min η1 (by linarith), fun x hx => fall x (hx.trans (min_le_left _ _)), fun η e1 e2 => ?_⟩
  have h1 : ∀ᶠ z in 𝓝 r, HasDerivAt (phase A m) (upperDer A m z) z := by
    filter_upwards [(isOpen_lt continuous_const continuous_im).mem_nhds hr] with z hz using (phase_deriv A m hz).1
  have T : 0 < (2 * Real.pi)⁻¹ := by positivity
  have t1 : ∀ t : ℝ, t ≤ (2 * Real.pi)⁻¹ → 2 * Real.pi * t ≤ 1 := fun t h => by
    have := mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ 2 * Real.pi)
    rwa [mul_inv_cancel₀ (by positivity)] at this
  have im : ∀ x : ℝ, (r + x).im = r.im := fun x => by simp
  have key := laplace_limit (φ := fun x : ℝ => phase A m (r + x) - phase A m r) (η := η) (T := (2 * Real.pi)⁻¹) (C := C)
    (F := fun t x => exp (-(phase A m r / t + Real.pi * I * (A / 2 + m))) *
      powKernel A D (b t) (m / b t) ((1 + b t ^ 2 + (r + x)) / (2 * b t)))
    ha (show 0 < -a / 4 by linarith) e1 T C0
    (fun u => by
      have := Complex.StateHeight.second_order h1 h2 h0 u
      simpa only [ofReal_mul] using this)
    (fun x hx => fall x (hx.trans (e2.trans (min_le_left _ _))))
    (fun t h h' x hx => ?_) (fun t h h' x hx => ?_)
  · refine key.congr fun t => ?_
    rw [intervalIntegral.integral_const_mul]
  · obtain ⟨b1, b2⟩ := hb t h
    have b0 : b t ≠ 0 := by intro e; rw [e] at b1; simp at b1
    obtain ⟨w, hw⟩ : ∃ w, w = (1 + b t ^ 2 + (r + x)) / (2 * b t) := ⟨_, rfl⟩
    have hw' : 2 * b t * w = 1 + b t ^ 2 + (r + x) := by rw [hw]; field_simp
    have k := congrArg Complex.im hw'
    rw [b2, show 2 * b t * w = ((2 * (b t).re : ℝ) : ℂ) * ((1 + I) * w) by nth_rw 1 [(axis_root h b2).1]; push_cast; ring,
      im_ofReal_mul] at k
    simp at k
    have d := (axis_diff_shift A D (m / b t) h b2 b1 (w := w) (Or.inr (by linarith))).continuousAt
    rw [hw] at d
    have g := ContinuousAt.comp (f := fun x : ℝ => (1 + b t ^ 2 + (r + x)) / (2 * b t)) (x := x) d (by fun_prop)
    exact (continuousAt_const.mul g).continuousWithinAt
  · obtain ⟨b1, b2⟩ := hb t h
    have b0 : b t ≠ 0 := by intro e; rw [e] at b1; simp at b1
    have re : (r + x).re ≤ 0 := by
      have : |x| ≤ -r.re := hx.trans (e2.trans (min_le_right _ _))
      simp; linarith [le_abs_self x]
    obtain ⟨ε, q1, q2⟩ := hC t (b t) ((1 + b t ^ 2 + (r + x)) / (2 * b t)) (r + x) h (t1 t h') b1 b2 (by field_simp) (im x).ge re
    refine ⟨ε, q1, ?_⟩
    beta_reduce
    rw [q2, ← exp_add]; congr 1; ring

end Complex.StateAxis

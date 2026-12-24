import QOU.Transcendental.MathlibExt.DilogPartAConvergence.RiemannErrorBound

/-!
# `DilogPartAConvergence`, step 9 of 14: `h_bounds_Ioc`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 h_bounds_Ioc
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-! ### B3.4 — the tail `∫₀^b h` -/

/-- `0 ≤ h(u) ≤ x/(1-x)` on `(0,1]` (the integrand is bounded near `0`). -/
theorem h_bounds_Ioc {x u : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hu0 : 0 < u) (hu1 : u ≤ 1) :
    0 ≤ -Real.log (1 - x * u) / u ∧ -Real.log (1 - x * u) / u ≤ x / (1 - x) := by
  have hxu1 : x * u < 1 := by nlinarith [mul_le_mul_of_nonneg_left hu1 hx0.le]
  have h1xu : (0 : ℝ) < 1 - x * u := by linarith
  have h1x : (0 : ℝ) < 1 - x := by linarith
  have hnn : (0 : ℝ) ≤ -Real.log (1 - x * u) := by
    have hlp : Real.log (1 - x * u) ≤ 0 :=
      Real.log_nonpos h1xu.le (by nlinarith [mul_nonneg hx0.le hu0.le])
    linarith
  refine ⟨div_nonneg hnn hu0.le, ?_⟩
  have hlog2 : -Real.log (1 - x * u) * (1 - x * u) ≤ x * u := by
    have h := Real.one_sub_inv_le_log_of_pos h1xu
    have hmul : (1 - (1 - x * u)⁻¹) * (1 - x * u) ≤ Real.log (1 - x * u) * (1 - x * u) :=
      mul_le_mul_of_nonneg_right h h1xu.le
    have hlhs : (1 - (1 - x * u)⁻¹) * (1 - x * u) = -(x * u) := by field_simp; ring
    rw [hlhs] at hmul; nlinarith [hmul]
  rw [div_le_iff₀ hu0, div_mul_eq_mul_div, le_div_iff₀ h1x]
  have hle : -Real.log (1 - x * u) * (1 - x) ≤ -Real.log (1 - x * u) * (1 - x * u) :=
    mul_le_mul_of_nonneg_left (by nlinarith [mul_le_mul_of_nonneg_left hu1 hx0.le]) hnn
  linarith [hle, hlog2]

end DilogPartAConvergence

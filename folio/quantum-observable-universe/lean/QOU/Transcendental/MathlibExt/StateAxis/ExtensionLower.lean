import QOU.Transcendental.MathlibExt.StateAxis.ExtensionUpper
import QOU.Transcendental.MathlibExt.FaddeevStateIntegral

/-!
# Faddeev's function below the real axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 extension_lower
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev QOU.MathlibExt in
/-- **Below the real axis**, for `b² = it` and to the right of the poles, Faddeev's function is at most a multiple of the Gauss
factor times `e^{−Li₂(−e^{−πiz})/(2πt)}`. This is the inversion relation. -/
theorem extension_lower {t : ℝ} (ht : 0 < t) (h1 : 2 * Real.pi * t ≤ 1) {b w z : ℂ} (hr : 0 < b.re) (hb : b ^ 2 = t * I)
    (hw : 2 * b * w = 1 + b ^ 2 + z) (hy : z.im ≤ 0) (hx : 2 * t ≤ Real.pi * (1 + z.re)) :
    ‖extension b w‖ ≤ 2 * Real.exp 16 * ‖gauss b w‖ *
      Real.exp (-(cLiTwo (-exp (-(Real.pi * I * z)))).re / (2 * Real.pi * t)) := by
  have pi := Real.pi_pos
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have x0 : 0 < 1 + z.re := by by_contra h; nlinarith
  have hw' : 2 * b * (b + b⁻¹ - w) = 1 + b ^ 2 + -z := by
    have : 2 * b * (b + b⁻¹ - w) = 2 * b ^ 2 + 2 - 2 * b * w := by field_simp
    rw [this, hw]; ring
  have e : ∀ {v z : ℂ}, 2 * b * v = 1 + b ^ 2 + z → ∀ m n : ℕ, v * b = -(m + n * (b * b)) →
      1 + z.re = -(2 * m) ∧ t + z.im = -(2 * n * t) := fun {v z} hv m n h => by
    have k : 1 + t * I + z = -(2 * m + 2 * n * (t * I)) := by
      rw [← hb, ← hv, show 2 * b * v = 2 * (v * b) by ring, h]; ring
    have r := congrArg re k
    have i := congrArg im k
    simp at r i
    constructor <;> linarith
  have E := extension_mul_extension (b := b) (w := w) hr (fun m n h => by
      have := (e hw m n h).1
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      linarith) (fun m n h => by
      have := (e hw' m n h).2
      rw [neg_im] at this
      have : 0 ≤ 2 * (n : ℝ) * t := by positivity
      linarith)
  have u := (extension_upper ht h1 hr hb hw' (by simpa using hy)).2 (by rw [neg_re, sub_neg_eq_add]; exact hx)
  rw [mul_neg] at u
  rw [← E, norm_mul, neg_div, Real.exp_neg, ← div_eq_mul_inv, le_div_iff₀ (Real.exp_pos _)]
  calc _ ≤ ‖extension b w‖ * _ := mul_le_mul_of_nonneg_left u (norm_nonneg _)
    _ = _ := by ring

end Complex.StateAxis

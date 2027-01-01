import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Edges.XiCFacts

/-!
# The other edges of the contour: `kernelC_left`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `kernelC_left`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

/-- The kernel on the line through the saddle point. -/
theorem kernelC_left {u : ℂ} {δ : ℝ} (hd : SmallData u δ) {N : ℕ} (hN : 0 < N) {y : ℝ}
    (hy : 2 ≤ y) : ‖exp (2 * Real.pi * I * ((saddle u).re + y * I) / (xiC u / N))‖ ≤
      Real.exp (-(u.re / 41 * N)) := by
  have hpi := Real.pi_gt_three
  have ha := hd.pos
  obtain ⟨t1, t2, -, -, t3, t4⟩ := xiC_facts hd.small
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hn : 0 < ‖xiC u‖ ^ 2 := by positivity
  have e : 2 * Real.pi * I * ((saddle u).re + y * I) / (xiC u / N) = ((2 * Real.pi * N : ℝ) : ℂ) *
      ((-y + (saddle u).re * I) / xiC u) := by
    rw [div_div_eq_mul_div]; push_cast; linear_combination 2 * Real.pi * y * N / xiC u * I_sq
  rw [norm_exp, Real.exp_le_exp, e, Complex.re_ofReal_mul, Complex.div_re,
    Complex.normSq_eq_norm_sq, xiC_re]
  have hx := (abs_le.1 hd.re_le).2
  set x := (saddle u).re
  have e2 : (-(y : ℂ) + x * I).re = -y ∧ (-(y : ℂ) + x * I).im = x := by simp
  rw [e2.1, e2.2, ← add_div, mul_div_assoc', div_le_iff₀ hn]
  have k1 : x * (xiC u).im ≤ u.re := by
    norm_num at t1 t2
    rcases le_total x 0 with g | g <;> nlinarith
  have k2 : -y * u.re + x * (xiC u).im ≤ -u.re := by nlinarith
  have k3 : u.re / 41 * N * ‖xiC u‖ ^ 2 ≤ u.re * N := by
    have : u.re / 41 * N * ‖xiC u‖ ^ 2 ≤ u.re / 41 * N * 41 := by gcongr
    linarith
  have k4 : 0 < u.re * N := by positivity
  have k5 := mul_le_mul_of_nonneg_left k2 (by positivity : 0 ≤ 2 * Real.pi * N)
  nlinarith

end MathlibExt.MurakamiYokota

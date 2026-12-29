import QOU.Transcendental.MathlibExt.StateAxis.AxisLineLe
import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerEq

/-!
# The state integral at zeta = 0 on the imaginary axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 axis_zero_le
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.StateHeight Complex.Faddeev in
/-- **The analytic state integral at `ζ = 0` for `b² = it`** is at most a multiple of `(Re b)⁻¹ e^{M/t}`, with `M` the value of the
exponent at the critical point. -/
theorem axis_zero_le {A D : ℕ} (hAD : A + D = 3) (hA : 0 < A) (hD : 0 < D) {G : ℂ → ℂ → ℂ} (hG : IsPower A D G) {z₀ : ℂ}
    (h1 : -1 < z₀.re) (h2 : z₀.re < 0) (crit : actionDer A D 0 z₀ = 0) (σ1 : -1 < z₀.re + z₀.im) (σ2 : z₀.re + z₀.im < 0)
    {κ : ℝ} (hκ : 0 < κ) (hup : ∀ E : ℂ, ‖E‖ ≤ Real.exp (-(Real.pi * (1 + (z₀.re + z₀.im)))) →
      A * Real.pi / 2 * (z₀.re + z₀.im) + 3 / 2 * ((1 + I) * log (1 + E)).re ≤ -κ)
    (hlo : ∀ E : ℂ, ‖E‖ ≤ Real.exp (Real.pi * (z₀.re + z₀.im)) →
      κ ≤ -(D * Real.pi / 2 * (z₀.re + z₀.im)) + 3 / 2 * ((1 + I) * log (1 + E)).re) :
    ∃ C : ℝ, ∀ (t : ℝ) (b : ℂ), 0 < t → 2 * Real.pi * t ≤ 1 → 2 * t ≤ Real.pi * (1 + (z₀.re + z₀.im)) → 0 < b.re →
      b ^ 2 = t * I → ‖G 0 b‖ ≤
        C * (b.re⁻¹ * Real.exp (((-I * action A D 0 z₀).re + (A * Real.pi / 4 - Real.pi / 8)) / t)) := by
  have pi := Real.pi_pos
  obtain ⟨C, hC⟩ := axis_line_le hAD h1 h2 crit σ1 σ2 hκ (by simpa using hup) (by simpa using hlo)
  refine ⟨C, fun t b ht t1 t2 hr hb => ?_⟩
  have c := hC t b ht t1 t2 hr hb
  rw [mul_zero, add_zero, ofReal_zero, zero_div] at c
  obtain ⟨eb, et⟩ := axis_root ht hb
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have tt : t < 1 := by nlinarith [Real.two_le_pi]
  have n : ‖b‖ < 1 := by
    have : ‖b‖ ^ 2 = t := by rw [← norm_pow, hb, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.le]
    nlinarith [norm_nonneg b]
  have inv : b⁻¹.re = 1 / (2 * b.re) := by
    have im : b.im = b.re := by have := congrArg im eb; simpa using this
    rw [inv_re, normSq_apply, im]; field_simp; ring
  have hh : (b + b⁻¹).re / 2 - (1 + (z₀.re + z₀.im) + t) / (4 * b.re) = -(z₀.re + z₀.im) / (4 * b.re) := by
    rw [add_re, inv, ← et]; field_simp; ring
  have hp : 0 < -(z₀.re + z₀.im) / (4 * b.re) := div_pos (by linarith) (by positivity)
  have A0 : (0 : ℝ) < A := by exact_mod_cast hA
  have D0 : (0 : ℝ) < D := by exact_mod_cast hD
  rwa [isPower_eq hG hr n (h := (1 + (z₀.re + z₀.im) + t) / (4 * b.re)) (div_pos (by linarith) (by positivity))
    ⟨by rw [hh, zero_re, add_zero]; exact mul_pos A0 hp, by rw [hh, zero_re, sub_zero]; exact mul_pos D0 hp⟩]

end Complex.StateAxis

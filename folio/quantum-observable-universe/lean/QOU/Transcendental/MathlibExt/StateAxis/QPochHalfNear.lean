import QOU.Transcendental.MathlibExt.StateAxis.QPochHalfReal

/-!
# The q-Pochhammer symbol near q = 1, inside the disc

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 qPoch_half_near
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open MathlibExt.FigureEightGrowth MathlibExt.QPochhammerTheta QOU.MathlibExt in
/-- **Inside the disc the error of the dilogarithm approximation is `O(h)`**. -/
theorem qPoch_half_near {h ρ : ℝ} (hh : 0 < h) (hρ : ρ < 1) {x : ℂ} (hx : ‖x‖ ≤ ρ) :
    ∃ r : ℂ, qPochInf (x * exp (-(h / 2 : ℂ))) (exp (-(h : ℂ))) = exp (-(cLiTwo x / h) - r) ∧ ‖r‖ ≤ 2 * h * (1 - ρ)⁻¹ := by
  obtain ⟨r, hr, he⟩ := qPochInf_half_eq (h := h) (by simpa using hh) (hx.trans hρ.le)
  refine ⟨r, he, ?_⟩
  have ρ0 : 0 ≤ ρ := (norm_nonneg _).trans hx
  rw [← hr.tsum_eq]
  refine tsum_of_norm_bounded ((hasSum_geometric_of_lt_one ρ0 hρ).mul_left (2 * h)) fun m => ?_
  rcases eq_or_ne m 0 with rfl | hm
  · simp; exact hh.le
  have hm' : (0 : ℝ) < m := by exact_mod_cast Nat.pos_of_ne_zero hm
  have mh : 0 < (m : ℝ) * h := by positivity
  have re : ((m : ℂ) * h) = ((m * h : ℝ) : ℂ) := by push_cast; ring
  have n : ‖((m * h : ℝ) : ℂ)‖ = m * h := by rw [norm_real, Real.norm_of_nonneg mh.le]
  have a := norm_cschRem_le' (s := ((m * h : ℝ) : ℂ)) (by simpa using mh)
  rw [ofReal_re] at a
  have key : ‖cschRem ((m * h : ℝ) : ℂ)‖ ≤ 2 * (m * h) := by
    rcases le_total ((m : ℝ) * h) 1 with c | c
    · have := norm_cschRem_le (s := ((m * h : ℝ) : ℂ)) (by simpa using mh) (by rwa [n])
      rw [n] at this; linarith
    · refine a.trans ?_
      rw [div_le_iff₀ mh]; nlinarith
  rw [norm_mul, norm_div, norm_pow, Complex.norm_natCast, re]
  calc _ ≤ ρ ^ m / m * (2 * (m * h)) := by gcongr
    _ = _ := by field_simp

end Complex.StateAxis

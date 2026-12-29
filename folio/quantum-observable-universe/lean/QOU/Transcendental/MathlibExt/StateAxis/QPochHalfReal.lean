import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics
import QOU.Transcendental.MathlibExt.FigureEightGrowth.Kernel

/-!
# The infinite product with half shift for real step

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 qPoch_half_real
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open MathlibExt.FigureEightGrowth MathlibExt.QPochhammerTheta QOU.MathlibExt in
/-- **`(x e^{−h/2}; e^{−h})_∞ = e^{−Li₂(x)/h}` up to a factor between `e^{−16}` and `e^{16}`**, uniformly for `|x| ≤ 1` and
`0 < h ≤ 1`. -/
theorem qPoch_half_real {h : ℝ} (hh : 0 < h) (h1 : h ≤ 1) {x : ℂ} (hx : ‖x‖ ≤ 1) :
    ∃ r : ℂ, qPochInf (x * exp (-(h / 2 : ℂ))) (exp (-(h : ℂ))) = exp (-(cLiTwo x / h) - r) ∧ ‖r‖ ≤ 16 := by
  obtain ⟨r, hr, he⟩ := qPochInf_half_eq (h := h) (by simpa using hh) hx
  refine ⟨r, he, ?_⟩
  obtain ⟨N, hN⟩ : ∃ N, N = ⌈h⁻¹⌉₊ := ⟨_, rfl⟩
  have hi : 1 ≤ h⁻¹ := (one_le_inv₀ hh).2 h1
  have N1 : h⁻¹ ≤ N := hN ▸ Nat.le_ceil _
  have N2 : (N : ℝ) ≤ 2 * h⁻¹ := by have := Nat.ceil_lt_add_one (a := h⁻¹) (by positivity); rw [← hN] at this; linarith
  have N0 : (0 : ℝ) < N := by linarith
  have hN2 : h ≤ 2 * (1 / N) := by
    rw [mul_one_div, le_div_iff₀ N0]
    calc h * N ≤ h * (2 * h⁻¹) := by gcongr
      _ = 2 := by field_simp
  obtain ⟨hs, hs4⟩ := sum_min_bound N (by exact_mod_cast N0)
  rw [← hr.tsum_eq]
  refine (tsum_of_norm_bounded (hs.hasSum.mul_left 4) fun m => ?_).trans (by linarith)
  rcases eq_or_ne m 0 with rfl | hm
  · simp
  have hm' : (0 : ℝ) < m := by exact_mod_cast Nat.pos_of_ne_zero hm
  have mh : 0 < (m : ℝ) * h := by positivity
  have re : ((m : ℂ) * h) = ((m * h : ℝ) : ℂ) := by push_cast; ring
  have n : ‖((m * h : ℝ) : ℂ)‖ = m * h := by rw [norm_real, Real.norm_of_nonneg mh.le]
  have a := norm_cschRem_le' (s := ((m * h : ℝ) : ℂ)) (by simpa using mh)
  rw [ofReal_re] at a
  have h2 : ‖x‖ ^ m / m ≤ 1 / m := by gcongr; exact pow_le_one₀ (norm_nonneg _) hx
  have key : ‖cschRem ((m * h : ℝ) : ℂ)‖ ≤ 2 * (m * h) ∧ ‖cschRem ((m * h : ℝ) : ℂ)‖ ≤ 2 / (m * h) := by
    refine ⟨?_, a⟩
    rcases le_total ((m : ℝ) * h) 1 with c | c
    · have := norm_cschRem_le (s := ((m * h : ℝ) : ℂ)) (by simpa using mh) (by rwa [n])
      rw [n] at this; linarith
    · refine a.trans ?_
      rw [div_le_iff₀ mh]; nlinarith
  rw [if_neg hm, norm_mul, norm_div, norm_pow, Complex.norm_natCast, re, mul_min_of_nonneg _ _ (by norm_num : (0 : ℝ) ≤ 4)]
  refine le_min ?_ ?_
  · refine (mul_le_mul h2 key.1 (norm_nonneg _) (by positivity)).trans ?_
    calc 1 / (m : ℝ) * (2 * (m * h)) = 2 * h := by field_simp
      _ ≤ _ := by linarith
  · refine (mul_le_mul h2 key.2 (norm_nonneg _) (by positivity)).trans ?_
    calc 1 / (m : ℝ) * (2 / (m * h)) = 2 * h⁻¹ / m ^ 2 := by field_simp
      _ ≤ 4 * N / m ^ 2 := by gcongr; linarith
      _ = _ := by ring

end Complex.StateAxis

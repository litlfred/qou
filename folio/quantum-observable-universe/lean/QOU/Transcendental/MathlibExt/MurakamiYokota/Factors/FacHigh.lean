import QOU.Transcendental.MathlibExt.MurakamiYokota.Factors.FacMid

/-!
# The factors of the sum: `fac_high`

Bounds for the factors at `t = (i + 1/2)/(N + i + 1/2)`.

Archimedean step: T3 fac_high
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

/-- The largest factors. The difference of cosines is the factor (`fac_eq_cos`). -/
theorem fac_high {N : ℕ} (hN : 0 < N) {a : ℝ} (ha : 0 < a) (haN : a ≤ (N + a) / 1000) {j : ℕ}
    (hj : (N + a) / 3 ≤ (j : ℝ) + 1) (hj2 : (j : ℝ) + 1 ≤ 2 * (N + a) / 3) :
    2.99 ≤ 2 * Real.cos (2 * Real.pi * (a / (N + a))) -
      2 * Real.cos (2 * Real.pi * ((j + 1) / (N + a))) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hL : 0 < N + a := by positivity
  have hpi := Real.pi_pos
  have h1 : (1 : ℝ) / 3 ≤ ((j : ℝ) + 1) / (N + a) := by rw [le_div_iff₀ hL]; linarith
  have h2 : ((j : ℝ) + 1) / (N + a) ≤ 2 / 3 := by rw [div_le_iff₀ hL]; linarith
  set x := ((j : ℝ) + 1) / (N + a)
  have h3 : 1 / 2 ≤ Real.cos (2 * Real.pi * x - Real.pi) := by
    rw [← Real.cos_pi_div_three, ← Real.cos_abs (2 * Real.pi * x - Real.pi)]
    refine Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith) ?_
    rw [abs_le]; constructor <;> nlinarith
  rw [Real.cos_sub_pi] at h3
  have h5 := two_cos_ge hN ha haN
  norm_num at h5 ⊢
  linarith

end MathlibExt.MurakamiYokota

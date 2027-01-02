import QOU.Transcendental.MathlibExt.MurakamiYokota.Factors.FacEqCos

/-!
# The factors of the sum: `fac_mid`

Bounds for the factors at `t = (i + 1/2)/(N + i + 1/2)`.

Archimedean step: T3 fac_mid
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

/-- The factors in the middle. The difference of cosines is the factor (`fac_eq_cos`). -/
theorem fac_mid {N : ℕ} (hN : 0 < N) {a : ℝ} (ha : 0 < a) (haN : a ≤ (N + a) / 1000) {j : ℕ}
    (hj : (N + a) / 6 - a ≤ (j : ℝ) + 1) (hj2 : (j : ℝ) + 1 ≤ (N + a) / 2) :
    0.98 ≤ 2 * Real.cos (2 * Real.pi * (a / (N + a))) -
      2 * Real.cos (2 * Real.pi * ((j + 1) / (N + a))) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hL : 0 < N + a := by positivity
  have hpi := Real.pi_pos
  have hpi2 := Real.pi_lt_d2
  have h1 : (1 : ℝ) / 6 - 1 / 1000 ≤ ((j : ℝ) + 1) / (N + a) := by
    rw [le_div_iff₀ hL]; linarith
  have h2 : ((j : ℝ) + 1) / (N + a) ≤ 1 / 2 := by rw [div_le_iff₀ hL]; linarith
  have h3 : Real.cos (2 * Real.pi * (((j : ℝ) + 1) / (N + a))) ≤
      Real.cos (2 * Real.pi * (1 / 6 - 1 / 1000)) :=
    Real.cos_le_cos_of_nonneg_of_le_pi (by nlinarith) (by nlinarith) (by nlinarith)
  have h4 := (abs_le.1 (abs_cos_sub_cos_le (2 * Real.pi * (1 / 6 - 1 / 1000)) (Real.pi / 3))).2
  rw [show 2 * Real.pi * (1 / 6 - 1 / 1000) - Real.pi / 3 = -(Real.pi / 500) by ring, abs_neg,
    abs_of_pos (by positivity), Real.cos_pi_div_three] at h4
  have h5 := two_cos_ge hN ha haN
  norm_num at h5 ⊢
  linarith

end MathlibExt.MurakamiYokota

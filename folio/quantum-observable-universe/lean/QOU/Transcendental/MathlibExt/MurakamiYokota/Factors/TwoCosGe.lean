import QOU.Transcendental.MathlibExt.MurakamiYokota.Factors.FacPos

/-!
# The factors of the sum: `two_cos_ge`

Bounds for the factors at `t = (i + 1/2)/(N + i + 1/2)`.

Archimedean step: T3 two_cos_ge
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

theorem two_cos_ge {N : ℕ} {a : ℝ} (hN : 0 < N) (ha : 0 < a) (haN : a ≤ (N + a) / 1000) :
    1.9999 ≤ 2 * Real.cos (2 * Real.pi * (a / (N + a))) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hL : 0 < N + a := by positivity
  have h1 : a / (N + a) ≤ 1 / 1000 := by rw [div_le_iff₀ hL]; linarith
  have h2 : 2 * Real.pi * (a / (N + a)) ≤ 0.0063 := by
    nlinarith [Real.pi_lt_d2, Real.pi_pos]
  have h3 : (2 * Real.pi * (a / (N + a))) ^ 2 ≤ 0.0063 ^ 2 :=
    pow_le_pow_left₀ (by have := Real.pi_pos; positivity) h2 2
  have h4 := Real.one_sub_sq_div_two_le_cos (x := 2 * Real.pi * (a / (N + a)))
  norm_num at h3 ⊢
  linarith

end MathlibExt.MurakamiYokota

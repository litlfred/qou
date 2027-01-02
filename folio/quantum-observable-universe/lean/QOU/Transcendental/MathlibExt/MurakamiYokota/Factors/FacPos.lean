import QOU.Transcendental.MathlibExt.MurakamiYokota.Factors.FacNear

/-!
# The factors of the sum: `fac_pos`

Bounds for the factors at `t = (i + 1/2)/(N + i + 1/2)`.

Archimedean step: T3 fac_pos
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

/-- The later factors are positive. The product of sines is the factor (`fac_eq_sin`). -/
theorem fac_pos {N : ℕ} (hN : 0 < N) {a : ℝ} (ha : 0 < a) {j : ℕ} (hj : a < (j : ℝ) + 1)
    (hjN : j + 1 < N) : 0 < 4 * Real.sin (Real.pi * ((j + 1 - a) / (N + a))) *
      Real.sin (Real.pi * ((j + 1 + a) / (N + a))) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hL : 0 < N + a := by positivity
  have hpi := Real.pi_pos
  have hjN' : (j : ℝ) + 1 < N := by exact_mod_cast hjN
  have h : ∀ x : ℝ, 0 < x → x < N + a → 0 < Real.sin (Real.pi * (x / (N + a))) := by
    intro x h1 h2
    refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
    exact mul_lt_of_lt_one_right hpi ((div_lt_one hL).2 h2)
  exact mul_pos (mul_pos (by norm_num) (h _ (by linarith) (by linarith)))
    (h _ (by positivity) (by linarith))

end MathlibExt.MurakamiYokota

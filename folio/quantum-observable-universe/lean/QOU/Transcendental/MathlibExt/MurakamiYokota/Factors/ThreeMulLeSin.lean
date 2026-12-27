import QOU.Transcendental.MathlibExt.MurakamiYokota.Factors.FacEqSin

/-!
# The factors of the sum: `three_mul_le_sin`

Bounds for the factors at `t = (i + 1/2)/(N + i + 1/2)`.

Archimedean step: T3 three_mul_le_sin
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

theorem three_mul_le_sin {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1 / 6) :
    3 * s ≤ Real.sin (Real.pi * s) := by
  have hpi := Real.pi_pos
  have hc : ConcaveOn ℝ (Set.Icc 0 Real.pi) Real.sin := strictConcaveOn_sin_Icc.concaveOn
  have h := hc.2 (Set.left_mem_Icc.2 hpi.le) (⟨by positivity, by linarith⟩ :
    Real.pi / 6 ∈ Set.Icc 0 Real.pi) (by linarith : (0 : ℝ) ≤ 1 - 6 * s)
    (by linarith : (0 : ℝ) ≤ 6 * s) (by ring)
  simp only [smul_eq_mul, Real.sin_zero, Real.sin_pi_div_six, mul_zero, zero_add] at h
  rw [show 6 * s * (Real.pi / 6) = Real.pi * s by ring] at h
  linarith

end MathlibExt.MurakamiYokota

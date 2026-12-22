import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.WhiteheadLinkPhaseMulProfile

/-!
# `WhiteheadLemma4Reduction`, step 3 of 10: `norm_whiteheadGaussParam_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 norm_whiteheadGaussParam_le
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

theorem norm_whiteheadGaussParam_le {N : ℕ} (hN : 0 < N) :
    ‖whiteheadGaussParam N‖ ≤ 1 / N := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  unfold whiteheadGaussParam
  rw [norm_div]
  have h1 : ‖(1 : ℂ) + Complex.I‖ ≤ 2 := by
    calc ‖(1 : ℂ) + Complex.I‖ ≤ ‖(1:ℂ)‖ + ‖Complex.I‖ := norm_add_le _ _
      _ = 2 := by simp; norm_num
  have h2 : ‖(2 * (N : ℂ))‖ = 2 * N := by
    rw [norm_mul]; simp
  rw [h2, div_le_div_iff₀ (by positivity) hNpos]
  nlinarith

end QOU.Knot.FigureEightVolume

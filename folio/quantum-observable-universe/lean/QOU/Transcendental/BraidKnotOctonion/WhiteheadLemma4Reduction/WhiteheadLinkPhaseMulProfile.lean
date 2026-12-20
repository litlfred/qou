import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.NormWhiteheadLinkPhase

/-!
# `WhiteheadLemma4Reduction`, step 2 of 10: `whiteheadLinkPhase_mul_profile`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 whiteheadLinkPhase_mul_profile
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

/-- **Profile × Fresnel phase = unimodular constant × chirped Gaussian (exact).** -/
theorem whiteheadLinkPhase_mul_profile {N : ℕ} (hN : 0 < N) (n : ℕ) :
    ((whiteheadGaussianProfile N n : ℝ) : ℂ) * whiteheadLinkPhase N n
      = Complex.exp ((((N : ℝ) * π / 8 : ℝ) : ℂ) * Complex.I)
        * whiteheadGauss N (n : ℤ) := by
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  unfold whiteheadGaussianProfile whiteheadLinkPhase whiteheadGauss cgaussTerm
    whiteheadGaussParam
  rw [Complex.ofReal_exp, ← Complex.exp_add, ← Complex.exp_add]
  congr 1
  push_cast
  field_simp
  ring

end QOU.Knot.FigureEightVolume

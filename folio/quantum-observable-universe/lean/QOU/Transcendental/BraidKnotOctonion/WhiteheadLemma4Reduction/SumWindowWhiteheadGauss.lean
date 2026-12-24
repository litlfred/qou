import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.NormTsumSubWindowWhiteheadGaussLe

/-!
# `WhiteheadLemma4Reduction`, step 7 of 10: `sum_window_whiteheadGauss`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 sum_window_whiteheadGauss
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

theorem sum_window_whiteheadGauss (N : ℕ) :
    ∑ n ∈ whiteheadWindow N, whiteheadGauss N n
      = ∑ n ∈ Finset.range N, whiteheadGauss N (n : ℤ) := by
  unfold whiteheadWindow
  rw [Finset.sum_map]
  rfl

end QOU.Knot.FigureEightVolume

import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.WhiteheadGaussianProfileLeOne

/-!
# `WhiteheadLemma4Reduction`, step 9 of 10: `whiteheadLinkMajorant_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 whiteheadLinkMajorant_eq
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

theorem whiteheadLinkMajorant_eq (N : ℕ) :
    whiteheadLinkMajorant N = ∑ n ∈ Finset.range N, whiteheadOuterWeight N n := rfl

end QOU.Knot.FigureEightVolume

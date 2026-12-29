import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagKoszul.ToCNeg

/-!
# The Koszul formula for the flag manifold, step 2 of 4: `toC_inj`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagKoszul`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_inj`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

theorem toC_inj {v w : E6} (h : toC v = toC w) : v = w := by rw [← ofC_toC v, h, ofC_toC]

end QOU.Eightfold.ButruilleNK.Flag

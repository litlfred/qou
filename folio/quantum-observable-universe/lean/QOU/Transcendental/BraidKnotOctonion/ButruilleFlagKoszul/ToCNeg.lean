import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel

/-!
# The Koszul formula for the flag manifold, step 1 of 4: `toC_neg`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagKoszul`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_neg`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

theorem toC_neg (v : E6) : toC (-v) = -toC v := map_neg toCL v

end QOU.Eightfold.ButruilleNK.Flag

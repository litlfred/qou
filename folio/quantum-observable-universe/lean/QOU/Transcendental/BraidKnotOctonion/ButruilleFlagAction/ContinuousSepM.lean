import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# The action of `SU(3)` on the flag manifold, step 1 of 15: `continuous_sepM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_sepM`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_sepM : Continuous sepM := by
  refine continuous_quot_lift _ (Continuous.prodMk ?_ ?_)
  · exact continuous_pi fun i => continuous_pi fun j =>
      (continuous_entry i 0).mul (continuous_star.comp (continuous_entry j 0))
  · exact continuous_pi fun i => continuous_pi fun j =>
      (continuous_star.comp (continuous_entry i 2)).mul
        (continuous_star.comp (continuous_star.comp (continuous_entry j 2)))

end QOU.Eightfold.ButruilleNK.Flag

import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.IsOpenCellM

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 6 of 16: `continuousOn_coordC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuousOn_coordC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuousOn_coordC : ContinuousOn coordC cell := by
  refine continuousOn_pi.mpr fun i => ?_
  have h0 : ContinuousOn (fun g : SU 3 => (g.1 0 0)⁻¹) cell :=
    (continuous_entry 0 0).continuousOn.inv₀ fun _ h => h.1
  have h2 : ContinuousOn (fun g : SU 3 => (star (g.1 2 2))⁻¹) cell :=
    (continuous_star.comp (continuous_entry 2 2)).continuousOn.inv₀ fun _ h => star_ne_zero.mpr h.2
  fin_cases i
  · exact h0.mul (continuous_entry 1 0).continuousOn
  · exact h0.mul (continuous_entry 2 0).continuousOn
  · exact (h2.mul (continuous_star.comp (continuous_entry 1 2)).continuousOn).neg

end QOU.Eightfold.ButruilleNK.Flag

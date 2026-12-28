import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousOnCoordC

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 7 of 16: `continuous_ofC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_ofC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_ofC : Continuous ofC := by
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases i
  · exact Complex.continuous_re.comp (continuous_apply 0)
  · exact Complex.continuous_im.comp (continuous_apply 0)
  · exact Complex.continuous_re.comp (continuous_apply 1)
  · exact Complex.continuous_im.comp (continuous_apply 1)
  · exact Complex.continuous_re.comp (continuous_apply 2)
  · exact Complex.continuous_im.comp (continuous_apply 2)

end QOU.Eightfold.ButruilleNK.Flag

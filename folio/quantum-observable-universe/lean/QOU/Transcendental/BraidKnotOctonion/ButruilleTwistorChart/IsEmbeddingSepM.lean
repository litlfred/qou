import BraidKnotOctonion.TwistorCell
import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 1 of 19: `isEmbedding_sepM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.isEmbedding_sepM`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

/-- The topology of the twistor space, as the space of the projections to the lines of `ℂ⁴`. -/
noncomputable instance : TopologicalSpace TwistM := TopologicalSpace.induced sepM inferInstance

theorem isEmbedding_sepM : Topology.IsEmbedding sepM := ⟨⟨rfl⟩, injective_sepM⟩

end QOU.Eightfold.ButruilleNK.Twistor

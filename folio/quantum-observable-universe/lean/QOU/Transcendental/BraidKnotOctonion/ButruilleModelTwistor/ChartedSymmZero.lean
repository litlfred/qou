import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor
import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 1 of 10: `charted_symm_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.charted_symm_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

theorem charted_symm_zero : charted.φ.symm 0 = charted.o := symm_zero

end QOU.Eightfold.ButruilleNK.Twistor

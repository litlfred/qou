import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.ExistsTorus

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`, step 7 of 9: `toC_inC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_inC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

theorem toC_inC (i : Fin 3) (z : ℂ) : toC (inC i z) = Pi.single i z := toC_ofC _

end QOU.Eightfold.ButruilleNK.Flag

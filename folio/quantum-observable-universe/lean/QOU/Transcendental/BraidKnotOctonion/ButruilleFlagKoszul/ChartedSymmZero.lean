import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagKoszul.ToCInj

/-!
# The Koszul formula for the flag manifold, step 3 of 4: `charted_symm_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagKoszul`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.charted_symm_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

theorem charted_symm_zero : charted.φ.symm 0 = charted.o := symm_zero

end QOU.Eightfold.ButruilleNK.Flag

import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.EvalL

/-!
# The determinant as a scalar product with a cross product

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.dotL_crossL`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open MathlibExt.FlagFrame NormedSpace

theorem dotL_crossL (x y z : C3) : dotL (crossL x y) z = vol x y z := rfl

end QOU.Eightfold.ButruilleNK.Flag

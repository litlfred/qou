import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.CoordT

/-!
# The complex conjugate of a linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.conj3_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology
open Filter MathlibExt.FlagFrame

/-- The complex conjugate of a linear map. -/
def conj3 (A : End3) : C3 →ₗ[ℂ] C3 where
  toFun x := star (A (star x))
  map_add' x y := by rw [star_add, map_add, star_add]
  map_smul' c x := by rw [star_smul, map_smul, star_smul, star_star]; rfl

theorem conj3_apply (A : End3) (x : C3) (i : Fin 3) : conj3 A x i = star (A (star x) i) := rfl

end QOU.Eightfold.ButruilleNK.Flag

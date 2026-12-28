import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.Conj3

/-!
# The complex conjugate of an element of `SU(3)`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.conj3_rep`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology
open Filter MathlibExt.FlagFrame

theorem conj3_rep (g : SU 3) : conj3 (rep3 g) = lin' g := LinearMap.ext fun x =>
  (star_lin g (star x)).trans (by rw [star_star])

end QOU.Eightfold.ButruilleNK.Flag

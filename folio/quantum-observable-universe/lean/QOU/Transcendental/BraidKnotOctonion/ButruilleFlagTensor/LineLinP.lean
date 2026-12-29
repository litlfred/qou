import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.LinePtQ

/-!
# The invariant tensors of the flag manifold, step 27 of 31: `line_linP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_linP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

theorem line_linP (u v : E6) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => lin g (ptP (toC (u + t • v))) i) (lin g (dP (toC v)) i) 0 := by
  simp only [lin_apply]
  exact (((line_ptP u v 0).const_mul _).add ((line_ptP u v 1).const_mul _)).add
    ((line_ptP u v 2).const_mul _)

end QOU.Eightfold.ButruilleNK.Flag

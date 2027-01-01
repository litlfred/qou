import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.LineLinP

/-!
# The invariant tensors of the flag manifold, step 28 of 31: `line_linQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_linQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

theorem line_linQ (u v : E6) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => lin' g (ptQ (toC (u + t • v))) i)
      (lin' g (dQ (toC u) (toC v)) i) 0 := by
  simp only [lin'_apply]
  exact (((line_ptQ u v 0).const_mul _).add ((line_ptQ u v 1).const_mul _)).add
    ((line_ptQ u v 2).const_mul _)

end QOU.Eightfold.ButruilleNK.Flag

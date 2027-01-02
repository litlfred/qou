import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ToCMove
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# The invariant tensors of the flag manifold, step 24 of 31: `line_toC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_toC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

theorem line_toC (u v : E6) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => toC (u + t • v) i) (toC v i) 0 := by
  have h : HasDerivAt (fun t : ℝ => u + t • v) v 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add u
  have h1 := (toCL.hasFDerivAt (x := u + (0 : ℝ) • v)).comp_hasDerivAt (0 : ℝ) h
  exact (hasDerivAt_pi.mp h1) i

end QOU.Eightfold.ButruilleNK.Flag

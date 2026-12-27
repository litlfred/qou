import QOU.BraidsAndKnots.NeumannFrames.SameFrame

/-!
# The same frame, turned
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume

theorem SameFrame.mul_right {g g' : SL2C} (h : SameFrame g g') (k : SL2C) : SameFrame (g * k) (g' * k) :=
  h.imp (fun h => by rw [h]) fun h => by rw [h, neg_mul]

end QOU.HyperbolicVolume.Neumann

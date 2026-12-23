import QOU.Transcendental.MathlibExt.PrimitiveDescent.TotalDTotalCone

/-!
# An explicit primitive of a form with zero class, step 4 of 7: `totalCone_totalEval`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveDescent`.

Archimedean step: T3 `SmoothForms.totalCone_totalEval`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

omit [CompleteSpace F] in
theorem totalCone_totalEval (hU : Convex ℝ (U : Set E)) (p p' : U) (t : TotalForms F U) :
    totalCone hU p (totalEval p' t) = 0 :=
  funext fun _ => map_zero (coneOp hU p)

end MathlibExt.SmoothForms

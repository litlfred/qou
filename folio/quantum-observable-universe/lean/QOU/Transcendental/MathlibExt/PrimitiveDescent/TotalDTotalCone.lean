import QOU.Transcendental.MathlibExt.PrimitiveDescent.TotalDTotalD

/-!
# An explicit primitive of a form with zero class, step 3 of 7: `totalD_totalCone`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveDescent`.

Archimedean step: T3 `SmoothForms.totalD_totalCone`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

theorem totalD_totalCone (hU : Convex ℝ (U : Set E)) (p : U) (t : TotalForms F U) :
    totalD (totalCone hU p t) = t - totalCone hU p (totalD t) - totalEval p t := by
  funext n
  match n with
  | 0 =>
    refine ext fun x hx => ?_
    change (0 : E [⋀^Fin 0]→L[ℝ] F) = (t 0).1 x - (coneOp hU p (d (t 0))).1 x -
      (constForm (eval p (t 0))).1 x
    rw [coneOp_d_zero hU p _ hx, sub_sub_cancel, eq_comm, sub_eq_zero]
    refine Eq.trans ?_ (ofFun_apply contDiffOn_const hx).symm
    ext v
    exact congrArg ((t 0).1 p) (Subsingleton.elim _ _)
  | n + 1 =>
    change d (coneOp hU p (t (n + 1))) = t (n + 1) - coneOp hU p (d (t (n + 1))) - 0
    rw [sub_zero]
    exact eq_sub_of_add_eq (d_coneOp_add hU p (t (n + 1)))

end MathlibExt.SmoothForms

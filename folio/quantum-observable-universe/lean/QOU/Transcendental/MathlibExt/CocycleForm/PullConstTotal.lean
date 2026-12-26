import QOU.Transcendental.MathlibExt.CocycleForm.PullTotalAvg

/-!
# The form of a cocycle, and its growth, step 10 of 13: `pull_constTotal`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.Cutoff.pull_constTotal`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))

omit [Group Γ] [CompleteSpace F] in
/-- The constant families are invariant under pullbacks. -/
theorem pull_constTotal {z : E → E} (hz : ContDiffOn ℝ ∞ z U) (hzU : MapsTo z U U) (b : F) (n : ℕ) :
    pull z hz hzU (constTotal U b n) = constTotal U b n :=
  match n with
  | 0 => ext fun y hy => by
    refine (pull_apply hz hzU _ hy).trans ?_
    refine (congrArg (fun w => ContinuousAlternatingMap.compContinuousLinearMap w (fderiv ℝ z y))
      (ofFun_apply contDiffOn_const (hzU hy))).trans ?_
    refine Eq.trans ?_ (ofFun_apply contDiffOn_const hy).symm
    rfl
  | _ + 1 => map_zero _

end Cutoff

end MathlibExt.SmoothForms

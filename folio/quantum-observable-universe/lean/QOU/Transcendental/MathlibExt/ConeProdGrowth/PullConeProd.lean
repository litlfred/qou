import QOU.Transcendental.MathlibExt.ConeGrowth
import QOU.Transcendental.MathlibExt.PrimitiveDescent

/-!
# The growth of products of cone operators, step 1 of 3: `pull_coneProd`

The overview is in `QOU.Transcendental.MathlibExt.ConeProdGrowth`.

Archimedean step: T3 `SmoothForms.pull_coneProd`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff Topology

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

omit [Group Γ] in
/-- The products of cone operators are natural for linear maps. -/
theorem pull_coneProd (hU : Convex ℝ (U : Set E)) (a : E →L[ℝ] E) (h : MapsTo a U U)
    (x x' : Γ → U) (hx : ∀ γ, (x' γ : E) = a (x γ)) (k : ℕ) (γ : Fin k → Γ)
    (t : TotalForms F U) (n : ℕ) :
    pull a a.contDiff.contDiffOn h (coneProd F hU x' k γ t n) =
      coneProd F hU x k γ (fun n => pull a a.contDiff.contDiffOn h (t n)) n := by
  induction k generalizing t with
  | zero => rfl
  | succ k ih =>
    refine (ih (Fin.tail γ) (totalCone hU (x' (γ 0)) t)).trans ?_
    refine congrArg (fun t => coneProd F hU x k (Fin.tail γ) t n) (funext fun n => ?_)
    have h₁ : x' (γ 0) = ⟨a (x (γ 0)), h (x (γ 0)).2⟩ := Subtype.ext (hx _)
    change pull a _ h (coneOp hU (x' (γ 0)) (t (n + 1))) = _
    rw [h₁]
    exact pull_coneOp hU hU a h (x (γ 0)) (t (n + 1))

end MathlibExt.SmoothForms

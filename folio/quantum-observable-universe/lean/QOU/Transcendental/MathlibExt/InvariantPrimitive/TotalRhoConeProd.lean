import QOU.Transcendental.MathlibExt.InvariantPrimitive.FormsRhoConeOp

/-!
# The invariant primitive of an invariant form with zero class, step 4 of 7: `totalRho_coneProd`

The overview is in `QOU.Transcendental.MathlibExt.InvariantPrimitive`.

Archimedean step: T3 `SmoothForms.SmoothAction.totalRho_coneProd`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

namespace SmoothAction

variable (A : SmoothAction Γ U) (σ : Γ →* (F →L[ℝ] F))

/-- The products of cone operators are equivariant. -/
theorem totalRho_coneProd (hU : Convex ℝ (U : Set E)) (L : Γ → E →L[ℝ] E)
    (hL : ∀ g, A.act g = L g) (x : Γ → U) (hx : ∀ g γ, (x (g * γ) : E) = A.act g (x γ)) (k : ℕ)
    (g : Γ) (γ : Fin k → Γ) (t : TotalForms F U) :
    A.totalRho σ g (coneProd F hU x k γ t) =
      coneProd F hU x k (fun i => g * γ i) (A.totalRho σ g t) := by
  induction k generalizing t with
  | zero => rfl
  | succ k ih =>
    refine (ih (Fin.tail γ) (totalCone hU (x (γ 0)) t)).trans ?_
    refine congrArg (coneProd F hU x k fun i => g * Fin.tail γ i) (funext fun n => ?_)
    exact A.formsρ_coneOp σ hU L hL g _ _ (hx g (γ 0)) _

end SmoothAction

end MathlibExt.SmoothForms

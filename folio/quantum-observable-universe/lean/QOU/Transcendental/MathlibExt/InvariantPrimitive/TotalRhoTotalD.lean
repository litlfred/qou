import QOU.Transcendental.MathlibExt.InvariantPrimitive.PostcompConeOp

/-!
# The invariant primitive of an invariant form with zero class, step 2 of 8: `totalRho_totalD`

The overview is in `QOU.Transcendental.MathlibExt.InvariantPrimitive`.

Archimedean step: T3 `SmoothForms.SmoothAction.totalRho_totalD`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

namespace SmoothAction

variable (A : SmoothAction Γ U) (σ : Γ →* (F →L[ℝ] F))

/-- The action on families of forms. -/
noncomputable def totalRho (g : Γ) : TotalForms F U →ₗ[ℝ] TotalForms F U :=
  LinearMap.pi fun n => A.formsρ σ n g ∘ₗ LinearMap.proj n

omit [CompleteSpace F] in
/-- The action commutes with the exterior derivative. -/
theorem totalRho_totalD (g : Γ) (t : TotalForms F U) :
    A.totalRho σ g (totalD t) = totalD (A.totalRho σ g t) := by
  funext n
  match n with
  | 0 => exact map_zero (A.formsρ σ 0 g)
  | n + 1 =>
    refine Eq.symm ((d_postcomp (σ g) _).trans (congrArg (postcomp (σ g)) ?_))
    exact d_pull _ _ _

end SmoothAction

end MathlibExt.SmoothForms

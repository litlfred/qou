import QOU.Transcendental.MathlibExt.InvariantPrimitive.TotalRhoConeProd

/-!
# The invariant primitive of an invariant form with zero class, step 5 of 8: `totalRho_constTotal`

The overview is in `QOU.Transcendental.MathlibExt.InvariantPrimitive`.

Archimedean step: T3 `SmoothForms.SmoothAction.totalRho_constTotal`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

namespace SmoothAction

variable (A : SmoothAction Γ U) (σ : Γ →* (F →L[ℝ] F))

omit [CompleteSpace F] in
/-- The action on constant functions. -/
theorem totalRho_constTotal (g : Γ) (y : F) :
    A.totalRho σ g (constTotal U y) = constTotal U (σ g y) := by
  funext n
  match n with
  | 0 =>
    refine ext fun x hx => ?_
    refine (A.formsρ_apply σ g (constForm y) hx).trans ?_
    refine Eq.trans ?_ (ofFun_apply contDiffOn_const hx).symm
    rw [show (constForm y : smoothForms F U 0).1 (A.act g⁻¹ x) = _ from
      ofFun_apply contDiffOn_const (A.mapsTo g⁻¹ hx)]
    rfl
  | n + 1 => exact map_zero (A.formsρ σ (n + 1) g)

end SmoothAction

end MathlibExt.SmoothForms

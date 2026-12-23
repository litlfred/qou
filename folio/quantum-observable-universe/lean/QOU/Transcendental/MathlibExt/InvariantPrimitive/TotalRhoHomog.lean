import QOU.Transcendental.MathlibExt.InvariantPrimitive.TotalRhoConstTotal

/-!
# The invariant primitive of an invariant form with zero class, step 6 of 7: `totalRho_homog`

The overview is in `QOU.Transcendental.MathlibExt.InvariantPrimitive`.

Archimedean step: T3 `SmoothForms.SmoothAction.totalRho_homog`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

namespace SmoothAction

variable (A : SmoothAction Γ U) (σ : Γ →* (F →L[ℝ] F))

omit [CompleteSpace F] in
/-- The action on a family with one term. -/
theorem totalRho_homog (g : Γ) (n : ℕ) (η : smoothForms F U n) :
    A.totalRho σ g (homog U n η) = homog U n (A.formsρ σ n g η) := by
  funext m
  by_cases h : m = n
  · subst h
    refine (congrArg (A.formsρ σ m g) (Pi.single_eq_same (M := fun n => smoothForms F U n) m η)).trans ?_
    exact (Pi.single_eq_same (M := fun n => smoothForms F U n) m _).symm
  · refine (congrArg (A.formsρ σ m g)
      (Pi.single_eq_of_ne (M := fun n => smoothForms F U n) h η)).trans ?_
    exact (map_zero _).trans (Pi.single_eq_of_ne (M := fun n => smoothForms F U n) h _).symm

end SmoothAction

end MathlibExt.SmoothForms

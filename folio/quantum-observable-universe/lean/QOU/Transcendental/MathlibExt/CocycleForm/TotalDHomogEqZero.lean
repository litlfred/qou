import QOU.Transcendental.MathlibExt.CocycleForm.HomogOfNe

/-!
# The form of a cocycle, and its growth, step 4 of 13: `totalD_homog_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.totalD_homog_eq_zero`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

omit [Group Γ] [CompleteSpace F] in
theorem totalD_homog_eq_zero {q : ℕ} {η : smoothForms F U q} (hη : d η = 0) :
    totalD (homog U q η) = 0 := by
  funext n
  match n with
  | 0 => rfl
  | n + 1 =>
    by_cases h : n = q
    · subst h
      exact (congrArg d (Pi.single_eq_same (M := fun n => smoothForms F U n) n η)).trans hη
    · exact (congrArg d (homog_of_ne η h)).trans (map_zero _)

end MathlibExt.SmoothForms

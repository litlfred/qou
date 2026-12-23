import QOU.Transcendental.MathlibExt.CocycleForm.CobdSignedCone

/-!
# The form of a cocycle, and its growth, step 3 of 13: `homog_of_ne`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.homog_of_ne`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

omit [Group Γ] [CompleteSpace F] in
theorem homog_of_ne {q n : ℕ} (η : smoothForms F U q) (h : n ≠ q) : homog U q η n = 0 :=
  Pi.single_eq_of_ne (M := fun n => smoothForms F U n) h η

end MathlibExt.SmoothForms

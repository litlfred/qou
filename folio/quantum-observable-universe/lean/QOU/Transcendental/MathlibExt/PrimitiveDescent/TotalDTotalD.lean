import QOU.Transcendental.MathlibExt.PrimitiveDescent.TotalDConstTotal

/-!
# An explicit primitive of a form with zero class, step 2 of 7: `totalD_totalD`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveDescent`.

Archimedean step: T3 `SmoothForms.totalD_totalD`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

omit [CompleteSpace F] in
theorem totalD_totalD (t : TotalForms F U) : totalD (totalD t) = 0 := by
  funext n
  match n with
  | 0 => rfl
  | 1 => exact map_zero d
  | n + 2 => exact d_d (t n)

end MathlibExt.SmoothForms

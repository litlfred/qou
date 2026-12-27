import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.BdConst

/-!
# `Bd.of_continuousOn`

Archimedean step: T1 Bd.of_continuousOn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

theorem Bd.of_continuousOn (hK : IsCompact K) (h : ContinuousOn f K) : Bd K f := by
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn h
  exact ⟨max C 0, le_max_right _ _, fun y hy _ => (hC y hy).trans (le_max_left _ _)⟩

end QOU.HyperbolicVolume.Neumann

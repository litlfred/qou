import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.BdMul

/-!
# `Bd.const`

Archimedean step: T1 Bd.const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

theorem Bd.const (c : E) : Bd K fun _ => c := ⟨‖c‖, norm_nonneg _, fun _ _ _ => le_rfl⟩

end QOU.HyperbolicVolume.Neumann

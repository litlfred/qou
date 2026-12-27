import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.BdAdd

/-!
# `Bd.neg`

Archimedean step: T1 Bd.neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

theorem Bd.neg (hf : Bd K f) : Bd K fun y => -f y := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => by rw [norm_neg]; exact h y hy h1⟩

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.BdOfReal

/-!
# `Bd.re`

Archimedean step: T1 Bd.re
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

theorem Bd.re {f : (Fin 3 → ℝ) → ℂ} (hf : Bd K f) : Bd K fun y => (f y).re := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => (Complex.abs_re_le_norm _).trans (h y hy h1)⟩

end QOU.HyperbolicVolume.Neumann

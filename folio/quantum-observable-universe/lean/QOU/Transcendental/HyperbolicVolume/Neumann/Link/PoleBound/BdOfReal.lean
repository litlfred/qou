import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.PoOfReal

/-!
# `Bd.ofReal`

Archimedean step: T1 Bd.ofReal
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

theorem Bd.ofReal {f : (Fin 3 → ℝ) → ℝ} (hf : Bd K f) : Bd K fun y => (f y : ℂ) := by
  obtain ⟨C, h0, h⟩ := hf
  exact ⟨C, h0, fun y hy h1 => by rw [Complex.norm_real]; exact h y hy h1⟩

end QOU.HyperbolicVolume.Neumann

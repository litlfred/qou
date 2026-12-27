import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.BdSub

/-!
# `Bd.mul`

Archimedean step: T1 Bd.mul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

theorem Bd.mul (hf : Bd K f) (hg : Bd K g) : Bd K fun y => f y * g y := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨C', h0', h'⟩ := hg
  exact ⟨C * C', mul_nonneg h0 h0', fun y hy h1 => (norm_mul_le _ _).trans (mul_le_mul (h y hy h1) (h' y hy h1) (norm_nonneg _) h0)⟩

end QOU.HyperbolicVolume.Neumann

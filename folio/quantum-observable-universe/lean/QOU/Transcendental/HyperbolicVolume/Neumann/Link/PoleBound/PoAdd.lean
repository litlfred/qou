import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.BdOfContinuousOn

/-!
# `Po.add`

Archimedean step: T1 Po.add
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

theorem Po.add (hf : Po K f) (hg : Po K g) : Po K fun y => f y + g y := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨C', h0', h'⟩ := hg
  exact ⟨C + C', add_nonneg h0 h0', fun y hy h1 => (norm_add_le _ _).trans ((add_le_add (h y hy h1) (h' y hy h1)).trans_eq (add_mul _ _ _).symm)⟩

end QOU.HyperbolicVolume.Neumann

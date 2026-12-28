import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.PoNeg

/-!
# `Po.sub`

Archimedean step: T1 Po.sub
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

theorem Po.sub (hf : Po K f) (hg : Po K g) : Po K fun y => f y - g y := by simpa only [sub_eq_add_neg] using hf.add hg.neg

end QOU.HyperbolicVolume.Neumann

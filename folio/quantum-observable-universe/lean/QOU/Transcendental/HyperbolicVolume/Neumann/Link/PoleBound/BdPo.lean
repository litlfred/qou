import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.PoMulBd

/-!
# `Bd.po`

A bounded function is at most a multiple of `1/ρ` on a compact set.

Archimedean step: T1 Bd.po
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

/-- A bounded function is at most a multiple of `1/ρ` on a compact set. -/
theorem Bd.po (hK : IsCompact K) (hf : Bd K f) : Po K f := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨R, hR⟩ := hK.exists_bound_of_continuousOn (f := fun y => √(axisSq y)) continuous_axisSq.sqrt.continuousOn
  refine ⟨C * |R|, by positivity, fun y hy h1 => (h y hy h1).trans ?_⟩
  have h2 : 0 < √(axisSq y) := Real.sqrt_pos.2 ((axisSq_nonneg y).lt_of_ne' h1)
  have h3 : √(axisSq y) ≤ |R| := (le_abs_self _).trans ((hR y hy).trans (le_abs_self _))
  rw [mul_assoc]
  exact le_mul_of_one_le_right h0 (by rw [← div_eq_mul_inv, one_le_div h2]; exact h3)

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound.BdIm

/-!
# Functions of the size `1/ρ` near an axis

`Bd K f`: the function `f` is bounded on `K`, outside the axis. `Po K f`: it is at most a multiple of `1/ρ` there, where `ρ` is the distance
to the axis.

Archimedean step: T3 po_angleForm
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

variable {E : Type*} [NormedRing E] {K : Set (Fin 3 → ℝ)} {f g : (Fin 3 → ℝ) → E}

/-- **The derivative of the angle has the size `1/ρ`.** -/
theorem po_angleForm (K : Set (Fin 3 → ℝ)) (k : Fin 3) : Po K fun y => angleForm y k := by
  refine ⟨1, zero_le_one, fun y _ h1 => ?_⟩
  have h2 : 0 < axisSq y := (axisSq_nonneg y).lt_of_ne' h1
  have h3 : 0 < √(axisSq y) := Real.sqrt_pos.2 h2
  have key : ∀ t : ℝ, t ^ 2 ≤ axisSq y → |t / axisSq y| ≤ 1 * (√(axisSq y))⁻¹ := fun t ht => by
    rw [abs_div, abs_of_pos h2, one_mul, div_le_iff₀ h2]
    refine (Real.abs_le_sqrt ht).trans_eq ?_
    rw [eq_inv_mul_iff_mul_eq₀ h3.ne']; exact Real.mul_self_sqrt h2.le
  rw [Real.norm_eq_abs]
  fin_cases k
  · show |(0 : ℝ)| ≤ _; rw [abs_zero]; positivity
  · exact key _ (by rw [axisSq, neg_sq]; exact le_add_of_nonneg_left (sq_nonneg _))
  · exact key _ (by rw [axisSq]; exact le_add_of_nonneg_right (sq_nonneg _))

end QOU.HyperbolicVolume.Neumann

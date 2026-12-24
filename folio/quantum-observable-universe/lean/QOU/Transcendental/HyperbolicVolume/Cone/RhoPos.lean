import QOU.Transcendental.HyperbolicVolume.Cone.IdealTetInftyEq

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `rho_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `rho_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The inversion `w ↦ 1/w̄` on ideal points, with `0 ↔ ∞`. -/
noncomputable def bInv : Option ℂ → Option ℂ
  | none => some 0
  | some w => if w = 0 then none else some ((‖w‖ ^ 2)⁻¹ • w)

/-- The swap `(a, w, c) ↦ (c, w, a)`, the linear action of the inversion. -/
def swapL : (ℝ × ℂ × ℝ) →ₗ[ℝ] (ℝ × ℂ × ℝ) where
  toFun x := (x.2.2, x.2.1, x.1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem rho_pos (p : H3) : 0 < ‖p.z‖ ^ 2 + p.t ^ 2 := by nlinarith [p.pos, sq_nonneg ‖p.z‖]

end QOU.HyperbolicVolume

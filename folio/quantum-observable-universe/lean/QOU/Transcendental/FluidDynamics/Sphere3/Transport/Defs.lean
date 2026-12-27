import QOU.Transcendental.FluidDynamics.Sphere3.Metric
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- `ℝ³`, the tangent space in the frame. -/
abbrev T3 := EuclideanSpace ℝ (Fin 3)

/-- The quaternion product `y a`, `a = a₀ i + a₁ j + a₂ k`. -/
noncomputable def frame (y : E4) : T3 →ₗ[ℝ] E4 where
  toFun a := !₂[-(y 1 * a 0) - y 2 * a 1 - y 3 * a 2, y 0 * a 0 - y 3 * a 1 + y 2 * a 2,
    y 3 * a 0 + y 0 * a 1 - y 1 * a 2, -(y 2 * a 0) + y 1 * a 1 + y 0 * a 2]
  map_add' a b := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c a := by ext i; fin_cases i <;> simp <;> ring

/-- The imaginary part of `ȳ w`. -/
noncomputable def comp (y : E4) : E4 →ₗ[ℝ] T3 where
  toFun w := !₂[-(y 1 * w 0) + y 0 * w 1 + y 3 * w 2 - y 2 * w 3,
    -(y 2 * w 0) - y 3 * w 1 + y 0 * w 2 + y 1 * w 3, -(y 3 * w 0) + y 2 * w 1 - y 1 * w 2 + y 0 * w 3]
  map_add' a b := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c a := by ext i; fin_cases i <;> simp <;> ring

end QOU.FluidDynamics.S3

import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: definitions

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

/-- `ℝ³`, the tangent space in the frame. -/
abbrev T3 := EuclideanSpace ℝ (Fin 3)

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The vertical unit vector. -/
noncomputable def e : T3 := !₂[0, 0, 1]

/-- The point as a vector of `ℝ³`. -/
noncomputable def pos' (p : H3) : T3 := !₂[p.z.re, p.z.im, p.t]

end QOU.FluidDynamics.H3

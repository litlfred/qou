import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The unit 3-sphere with its geodesic distance: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

/-- `ℝ⁴`. -/
abbrev E4 := EuclideanSpace ℝ (Fin 4)

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The unit 3-sphere. -/
@[ext]
structure S3 where
  v : E4
  norm_v : ‖v‖ = 1

end QOU.FluidDynamics

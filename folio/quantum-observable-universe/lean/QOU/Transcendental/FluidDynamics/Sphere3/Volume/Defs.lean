import QOU.Transcendental.FluidDynamics.Sphere3.Metric
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# The volume of a ball in the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

noncomputable instance : MeasurableSpace S3 := borel S3

instance : BorelSpace S3 := ⟨rfl⟩

/-- **The volume of the unit 3-sphere**, its surface measure in `ℝ⁴`. -/
noncomputable def vol : Measure S3 := (volume : Measure E4).toSphere.comap toSphere

/-- The cone of angle `R` about `p` in the unit ball. -/
def cone (p : E4) (R : ℝ) : Set E4 := {x | 0 < ‖x‖ ∧ ‖x‖ < 1 ∧ cos R * ‖x‖ < ⟪p, x⟫}

/-- The region of the half-plane under the cone. -/
noncomputable def region (R t r : ℝ) : ℝ :=
  if 0 < t ^ 2 + r ^ 2 ∧ t ^ 2 + r ^ 2 < 1 ∧ cos R * √(t ^ 2 + r ^ 2) < t then 1 else 0

end QOU.FluidDynamics.S3

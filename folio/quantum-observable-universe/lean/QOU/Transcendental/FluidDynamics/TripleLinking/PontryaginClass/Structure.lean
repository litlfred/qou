import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.NormQF

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: structure

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The point of the 3-sphere with the coordinates of a unit quaternion. -/
noncomputable def ptS (q : ℍ[ℝ]) (h : ‖q‖ = 1) : S3 := ⟨WithLp.toLp 2 ![q.re, q.imI, q.imJ, q.imK], by
  rw [← norm_qF]; exact h⟩

end QOU.TripleLinking

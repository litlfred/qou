import QOU.Core.TripleLinking.RotatingCircle
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy

/-!
# The degree of a map that commutes with a map into the 2-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The angle `2π a·x`. -/
noncomputable def linAng (a : Fin 3 → ℤ) (x : E3) : ℝ := 2 * π * ∑ i, (a i : ℝ) * x i

/-- The map `x ↦ exp (2π (a·x) G(x))` for a map `G` into the imaginary unit quaternions. -/
noncomputable def expMap (a : Fin 3 → ℤ) (G : E3 → ℍ[ℝ]) (x : E3) : ℍ[ℝ] := circ (cos (linAng a x)) (sin (linAng a x)) (G x)

/-- The integral of the pulled back area form over the slice `x i = s`. -/
noncomputable def sliceInt (G : E3 → ℍ[ℝ]) (i : Fin 3) (s : ℝ) : ℝ :=
  ∫ y in Icc (0 : Fin 2 → ℝ) 1, vol3 (G (i.insertNth s y)) (pDer G (i + 1) (i.insertNth s y)) (pDer G (i + 2) (i.insertNth s y))

/-- A continuously differentiable map of the 3-torus into the unit imaginary quaternions, whose degrees on the coordinate tori are `p`. -/
structure SphMap (G : E3 → ℍ[ℝ]) (p : Fin 3 → ℤ) : Prop where
  smooth : ContDiff ℝ 1 G
  per : IsPer G
  unit : ∀ x, ‖G x‖ = 1
  im : ∀ x, IsIm (G x)
  slice : ∀ i s, sliceInt G i s = 4 * π * p i

end QOU.TripleLinking

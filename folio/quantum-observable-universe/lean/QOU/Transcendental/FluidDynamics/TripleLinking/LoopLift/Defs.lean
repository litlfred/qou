import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees

/-!
# Lifts of families of loops in the complement of two curves: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift`.

-- Ref: [dgkmsv2009] §3 and §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The characteristic map with the third point fixed at `z`. -/
noncomputable def chB (X Y : ℝ → S3) (z : S3) (x : E3) : ℍ[ℝ] := qI (charMap (X (x 0)) (Y (x 1)) z)

/-- A time that runs through `[0, 1]` and has the period `2`. -/
noncomputable def swing (s : ℝ) : ℝ := (1 - cos (2 * π * s)) / 2

/-- The family `K` of paths lifts the family `C` of loops with the base point `b`, and the paths end at `exp (2π (a·x) f)`. -/
structure IsParamLift (X Y : ℝ → S3) (b : S3) (C : ℝ × ℝ → S3) (a : Fin 3 → ℤ) (K : ℝ × (ℝ × E3) → UQ) : Prop where
  cont : Continuous K
  per : ∀ (τ t : ℝ) (x : E3) (i : Fin 3), K (τ, (t, x + Pi.single i 1)) = K (τ, (t, x))
  start : ∀ τ x, K (τ, (0, x)) = 1
  stop : ∀ τ x, (K (τ, (1, x)) : ℍ[ℝ]) = expMap a (chB X Y b) x
  lift : ∀ τ, ∀ t ∈ Icc (0 : ℝ) 1, ∀ x, (K (τ, (t, x)) : ℍ[ℝ]) * chB X Y b x = chB X Y (C (τ, t)) x * K (τ, (t, x))
  flat : a 2 = 0

end QOU.TripleLinking

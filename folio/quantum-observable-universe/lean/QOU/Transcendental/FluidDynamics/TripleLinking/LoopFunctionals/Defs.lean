import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom

/-!
# The linking numbers of a loop as additive functions: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A periodic loop from a loop on `[0, 1]`. -/
noncomputable def perL (c : ℝ → S3) (s : ℝ) : S3 := c (Int.fract s)

end QOU.TripleLinking

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

section Paths

variable {X Y : ℝ → S3}

/-- The periodic loop of a path. -/
noncomputable def pLoop {a : Off X Y} (γ : Path a a) : ℝ → S3 := perL fun s => (γ.extend s : S3)

/-- The linking numbers of a loop, as values of two additive functions of paths. -/
structure IsLk (X Y : ℝ → S3) (r : ℤ) (P Q : PathHom (Off X Y) ℤ) : Prop where
  degs : ∀ {a : Off X Y} (γ : Path a a), LoopDegs X Y r (pLoop γ) (P.val γ) (Q.val γ)

end Paths

end QOU.TripleLinking

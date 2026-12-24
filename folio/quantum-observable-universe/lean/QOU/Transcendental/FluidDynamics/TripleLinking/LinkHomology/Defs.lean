import QOU.Core.TripleLinking.PeriodicFract
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat
import QOU.Transcendental.FluidDynamics.TripleLinking.RingKnot
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve

/-!
# Additive functions of loops in the complement of a two-component link: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- Two disjoint knots. -/
structure KnotPair (X Y : ℝ → S3) : Prop where
  hX : Knot X
  hY : Knot Y
  disj : ∀ s t, X s ≠ Y t

/-- The complement of the two curves in the coordinates from the point `X 0`. -/
def Off0 (X Y : ℝ → S3) : Set E3 := {y | unst (X 0) y ∈ Off X Y}

/-- The coordinates as a continuous map. -/
noncomputable def offChart (X Y : ℝ → S3) (y : Off0 X Y) : Off X Y := ⟨unst (X 0) y, y.2⟩

end QOU.TripleLinking

import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant

/-!
# Two pairs of curves with the same linking number: `isLink_const`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PairClass`.

Archimedean step: T2 `isLink_const`

-- Ref: H. Hopf, *Die Klassen der Abbildungen der n-dimensionalen Polyeder auf die n-dimensionale Sphäre*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A constant curve has the linking number `0` with every curve. -/
lemma isLink_const (γ : ℝ → S3) (b : S3) : IsLink γ (fun _ => b) 0 := fun p _ _ => by
  simp [S3.link, gaussInt, gauss]

end QOU.TripleLinking

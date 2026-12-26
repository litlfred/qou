import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.ExistsZetaLift

/-!
# The integer `ζ` of a loop in the complement of two curves: `exists_zeta`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant`.

Archimedean step: T2 `exists_zeta`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The integer `ζ` exists.** -/
theorem exists_zeta {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {r : ℤ} (hr : IsLink X Y r)
    {cx cy : ℝ → S3} (bx : BaseLoop X Y b cx) (dx : LoopDegs X Y r cx 0 1) (by' : BaseLoop X Y b cy) (dy : LoopDegs X Y r cy 1 0) :
    ∃ ζ, IsZeta X Y b r D ζ ∧ 2 * r ∣ ζ cx ∧ 2 * r ∣ ζ cy := by
  obtain ⟨ζ, -, -, h1, h2, h3, -⟩ := exists_zeta_lift hD h hr bx dx by' dy
  exact ⟨ζ, h1, h2, h3⟩

end QOU.TripleLinking

import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs

/-!
# The comparison of two links is even: `of_knot`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `of_knot`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- A knot in the complement. -/
lemma OffLoop.of_knot {X Y : ℝ → S3} (h : CurvePair X Y) {r : ℤ} (hr : IsLink X Y r) {c : ℝ → S3} (hc : Knot c) (o : ∀ s, c s ∈ Off X Y) {p q : ℤ}
    (hp : IsLink c Y p) (hq : IsLink c X q) : OffLoop X Y r c p q := by
  have pc : PerCurve c := ⟨isEmbedding_v.continuous_iff.2 hc.smooth.continuous, hc.periodic⟩
  obtain ⟨p', q', hd, hl⟩ := exists_hasDegs_charQ h hr pc o
  obtain ⟨l1, l2⟩ := hl c hc.closedCurve fun _ _ => rfl
  obtain rfl := l1.unique hc.closedCurve (closedCurve_of_smooth h.smoothY h.perY) hp
  obtain rfl := l2.unique hc.closedCurve (closedCurve_of_smooth h.smoothX h.perX) hq
  exact ⟨pc, o, hd⟩

end QOU.TripleLinking

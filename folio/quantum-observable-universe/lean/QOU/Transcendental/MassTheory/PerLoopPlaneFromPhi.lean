import QOU.Transcendental.MassTheory.PerLoopPlaneReeb
import QOU.MassTheory.PerLoopMeasureBettiRoute
import QOU.MassTheory.EmPerLoopMeasureConditional

/-!
# What Φ would decide: the per-loop plane's radial weight

Bean `qou-l4t2`. Owner (2026-12-04 19:59Z): *"explore alll."*; card ~19:59Z: μ₁ from the
Betti route. This file explores route "let Φ decide". It adds **no instance** of
`GermPeriodShare` (Φ stays open and owner-gated).

Suppose Φ holds (`GermPeriodShare μ₁ a₀`, i.e. `2μ₁ = a₀`), `μ₁` is the Betti value `1/(8π)`,
and `a₀` is the leading coefficient of a per-loop plane whose angle is the Reeb circle (weight
`1`) and whose radius has weight `w > 0`. Then:

* `radial_weight_of_phi`: `w = 1`. **Φ together with the Betti route forces the Reeb-plane
  reading** (`PerLoopPlaneReeb`).
* `fibreLine_refuted_by_phi`: under the same hypotheses the fibre-line reading
  (`w = q⁻²`) forces `q = 1`. So for `q ≠ 1` the fibre-line plane is incompatible with Φ plus
  the Betti route.

So the three are not independent: of {Φ, Betti route, fibre line}, at most two hold when
`q ≠ 1`. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PerLoopPlaneFromPhi

open Real PerLoopPlane QOU.MassTheory.EmPerLoopMeasureConditional

/-- **Φ + Betti ⇒ radial weight 1.** -/
theorem radial_weight_of_phi {w t : ℝ} (hw : 0 < w) (ht : 0 < t)
    [h : GermPeriodShare (1 / (8 * π)) (anisoLeadingCoeff 1 w t)] : w = 1 := by
  have hs := h.share
  rw [channelCount_eq_two, anisoLeadingCoeff_eq one_pos hw ht, one_mul] at hs
  have hpi : 0 < π := pi_pos
  have hsq : 0 < Real.sqrt w := Real.sqrt_pos.mpr hw
  have h1 : Real.sqrt w = 1 := by
    field_simp at hs
    nlinarith
  have := Real.sq_sqrt hw.le
  rw [h1] at this
  linarith

/-- **Φ + Betti refute the fibre line for `q ≠ 1`.** -/
theorem fibreLine_refuted_by_phi {q t : ℝ} (hq : 0 < q) (ht : 0 < t)
    [GermPeriodShare (1 / (8 * π)) (anisoLeadingCoeff 1 (q⁻¹ ^ 2) t)] : q = 1 := by
  have hw := radial_weight_of_phi (w := q⁻¹ ^ 2) (t := t) (by positivity) ht
  have hq0 : q ≠ 0 := hq.ne'
  have : q ^ 2 = 1 := by field_simp at hw; linarith
  nlinarith [sq_nonneg (q - 1), sq_nonneg (q + 1)]

end PerLoopPlaneFromPhi
end QOU.Archimedean

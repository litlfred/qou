import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.DerivDerivLob
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 7 of 10: `tetLine_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetLine_sum
-/

namespace QOU.Knot.Rivin

open Real

/-- Along the line, the three angles still sum to `π`. -/
theorem tetLine_sum (α β γ u v w t : ℝ) (hsum : α + β + γ = π) (htan : u + v + w = 0) :
    (α + t * u) + (β + t * v) + (γ + t * w) = π := by
  have : t * u + t * v + t * w = t * (u + v + w) := by ring
  rw [htan, mul_zero] at this; linarith

end QOU.Knot.Rivin

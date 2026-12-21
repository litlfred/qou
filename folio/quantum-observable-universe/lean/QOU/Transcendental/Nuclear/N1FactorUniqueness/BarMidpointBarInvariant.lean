import QOU.Transcendental.Nuclear.N1FactorUniqueness.PhaseForced
import QOU.Transcendental.Nuclear.N1FactorUniqueness

/-!
# `N1FactorUniqueness`, step 4 of 8: `barMidpoint_barInvariant`

Split from `QOU.Transcendental.Nuclear.N1FactorUniqueness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 barMidpoint_barInvariant
-/

namespace QOU.QBeta.N1FactorUniqueness

open Real

/-- The arc's chosen factor `M(a) = cos(a - δ/2)·cos(δ/2)` is bar-invariant —
the entry-2 bar-midpoint rule's output, in the forced phase. -/
theorem barMidpoint_barInvariant (δ : ℝ) : BarInvariant δ (δ / 2) (Real.cos (δ / 2)) :=
  const_free δ _

end QOU.QBeta.N1FactorUniqueness

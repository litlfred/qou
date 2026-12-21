import QOU.Transcendental.Nuclear.N1FactorUniqueness.BarMidpointBarInvariant
import QOU.Transcendental.Nuclear.N1FactorUniqueness

/-!
# `N1FactorUniqueness`, step 5 of 8: `c_limit`

Split from `QOU.Transcendental.Nuclear.N1FactorUniqueness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 c_limit
-/

namespace QOU.QBeta.N1FactorUniqueness

open Real

/-- **The convention-C limit.**  At `δ = 0` the factor is a bare cosine, which
is condition (iii); and there the bar action is `a ↦ -a`, under which `cos` is
already invariant.  This is why C could use a bare cosine and D cannot — the
bar-midpoint rule is *vacuous* in C, not satisfied by accident. -/
theorem c_limit (a : ℝ) :
    (Real.cos a + Real.cos (barPhase 0 a)) / 2 = Real.cos a := by
  rw [barMidpoint_eq]
  norm_num

end QOU.QBeta.N1FactorUniqueness

import QOU.Transcendental.Nuclear.N1FactorUniqueness.UncentredFailsOfPosOfLt
import QOU.Transcendental.Nuclear.N1FactorUniqueness

/-!
# `N1FactorUniqueness`, step 8 of 8: `c_rule_is_vacuous`

Split from `QOU.Transcendental.Nuclear.N1FactorUniqueness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 c_rule_is_vacuous
-/

namespace QOU.QBeta.N1FactorUniqueness

open Real

/-- **CONTROL — the C limit is not an accident of `δ = 0` arithmetic.**

Under convention C the bar action is `a ↦ -a` and `cos` is even, so the
bar-midpoint rule returns its input unchanged: the rule is *vacuous* in C.  That
is why C could carry a bare cosine, and the reason its unavailability under D is
structural rather than a gap in the search. -/
theorem c_rule_is_vacuous (a : ℝ) : Real.cos (barPhase 0 a) = Real.cos a := by
  unfold barPhase
  rw [zero_sub, Real.cos_neg]

end QOU.QBeta.N1FactorUniqueness

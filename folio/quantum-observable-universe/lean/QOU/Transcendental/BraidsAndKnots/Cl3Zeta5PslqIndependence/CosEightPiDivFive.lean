import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence.CosSixPiDivFive
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence

/-!
# `Cl3Zeta5PslqIndependence`, step 4 of 7: `cos_eight_pi_div_five`

Split from `QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 cos_eight_pi_div_five
-/

namespace QOU.BraidKnot.Cl3Zeta5PslqIndependence

open Real

lemma cos_eight_pi_div_five : Real.cos (8 * π / 5) = (Real.sqrt 5 - 1) / 4 := by
  rw [show 8 * π / 5 = -(2 * π / 5) + 2 * π by ring, Real.cos_add_two_pi, Real.cos_neg,
    cos_two_pi_div_five]

end QOU.BraidKnot.Cl3Zeta5PslqIndependence

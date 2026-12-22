import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence

/-!
# `Cl3Zeta5PslqIndependence`, step 2 of 7: `cos_four_pi_div_five`

Split from `QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 cos_four_pi_div_five
-/

namespace QOU.BraidKnot.Cl3Zeta5PslqIndependence

open Real

lemma cos_four_pi_div_five : Real.cos (4 * π / 5) = -((1 + Real.sqrt 5) / 4) := by
  rw [show 4 * π / 5 = π - π / 5 by ring, Real.cos_pi_sub, Real.cos_pi_div_five]

end QOU.BraidKnot.Cl3Zeta5PslqIndependence

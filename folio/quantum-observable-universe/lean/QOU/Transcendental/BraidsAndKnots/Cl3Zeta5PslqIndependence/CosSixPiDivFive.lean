import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence.CosFourPiDivFive
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence

/-!
# `Cl3Zeta5PslqIndependence`, step 3 of 7: `cos_six_pi_div_five`

Split from `QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 cos_six_pi_div_five
-/

namespace QOU.BraidKnot.Cl3Zeta5PslqIndependence

open Real

lemma cos_six_pi_div_five : Real.cos (6 * π / 5) = -((1 + Real.sqrt 5) / 4) := by
  rw [show 6 * π / 5 = π / 5 + π by ring, Real.cos_add_pi, Real.cos_pi_div_five]

end QOU.BraidKnot.Cl3Zeta5PslqIndependence

import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanFunctionalPi

/-!
# `BorromeanVolume`, step 12 of 18: `borromeanFunctional_three_quarters`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borromeanFunctional_three_quarters
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The saddle value: `G(3π/4) = 4·Cl₂(π/2)` — B1 antisymmetry route. -/
theorem borromeanFunctional_three_quarters :
    borromeanFunctional (3 * π / 4) = 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
  have hpi := Real.pi_pos
  unfold borromeanFunctional
  rw [show (2:ℝ) * (3 * π / 4) = 3 * π / 2 by ring,
    show (4:ℝ) * (3 * π / 4) - 2 * π = π by ring, clausen_pi]
  have h32 : clausen (3 * π / 2) = ClausenFunctionMathlibFiller.Cl_2 (3 * π / 2) :=
    clausen_eq_series ⟨by linarith, by linarith⟩
  have hanti := Cl_2_two_pi_sub (π / 2)
  rw [show 2 * π - π / 2 = 3 * π / 2 by ring] at hanti
  rw [h32, hanti]
  ring
end QOU.Knot.FigureEightVolume

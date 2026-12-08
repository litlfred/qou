import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadFunctionalPiDivTwo

/-!
# `WhiteheadChainVolume`, step 13 of 14: `whiteheadFunctional_quarter`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T1 whiteheadFunctional_quarter
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The saddle value: `WF(π/4) = 4·Cl₂(π/2)` — series bridge + antisymmetry. -/
theorem whiteheadFunctional_quarter :
    whiteheadFunctional (π / 4) = 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
  have hpi := Real.pi_pos
  unfold whiteheadFunctional
  rw [show (2:ℝ) * (π / 4) = π / 2 by ring,
    show π / 2 + π = 3 * π / 2 by ring]
  have h12 : clausen (π / 2) = ClausenFunctionMathlibFiller.Cl_2 (π / 2) :=
    clausen_eq_series ⟨by linarith, by linarith⟩
  have h32 : clausen (3 * π / 2) = ClausenFunctionMathlibFiller.Cl_2 (3 * π / 2) :=
    clausen_eq_series ⟨by linarith, by linarith⟩
  have hanti := Cl_2_two_pi_sub (π / 2)
  rw [show 2 * π - π / 2 = 3 * π / 2 by ring] at hanti
  rw [h12, h32, hanti]
  ring

end QOU.Knot.FigureEightVolume

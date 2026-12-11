import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.VolChartEqZeroOfNotMem

/-!
# `LobachevskyMaximum`, step 10 of 17: `volChart_regular_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T3 volChart_regular_pos
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- At the regular point the value is `3Λ(π/3) = Cl₂(π/3) > 0`. -/
theorem volChart_regular_pos : 0 < volChart ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) := by
  have hval : volChart ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ)
      = 3 * (Cl_2 (2 * (Real.pi / 3)) / 2) := by
    unfold volChart Lob
    rw [show Real.pi - Real.pi / 3 - Real.pi / 3 = 2 * (Real.pi / 3) / 2 * 2 - Real.pi / 3
      by ring]
    ring_nf
  rw [hval, three_Lob_pi_div_three]
  exact QOU.Knot.Cl_2_pi_div_three_pos

end IdealTetrahedronConcavity

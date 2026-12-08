import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.VolChartRegularPos

/-!
# `LobachevskyMaximum`, step 11 of 17: `exists_isMaxOn_angleSimplex`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 exists_isMaxOn_angleSimplex
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-! ### Existence of the maximiser -/

/-- **A maximiser exists, and it lies in the OPEN simplex.**

Compactness gives a maximum on the closed simplex; the boundary value `0` and
the strictly positive regular value push it into the interior.  This is the step
that makes T3's uniqueness non-vacuous. -/
theorem exists_isMaxOn_angleSimplex :
    ∃ m ∈ angleSimplex, IsMaxOn volChart angleSimplex m := by
  obtain ⟨m, hmS, hmax⟩ := isCompact_closedSimplex.exists_isMaxOn
    ⟨(Real.pi / 3, Real.pi / 3), by
      refine ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩⟩
    continuous_volChart.continuousOn
  have hreg : ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) ∈ closedSimplex :=
    ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hpos : 0 < volChart m := lt_of_lt_of_le volChart_regular_pos (hmax hreg)
  have hmem : m ∈ angleSimplex := by
    by_contra hcon
    rw [volChart_eq_zero_of_not_mem hmS hcon] at hpos
    exact lt_irrefl 0 hpos
  exact ⟨m, hmem, fun x hx => hmax (angleSimplex_subset_closed hx)⟩

end IdealTetrahedronConcavity

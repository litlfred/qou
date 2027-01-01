import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.ContinuousVolChart

/-!
# `LobachevskyMaximum`, step 9 of 17: `volChart_eq_zero_of_not_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 volChart_eq_zero_of_not_mem
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-! ### The boundary is where the volume vanishes -/

/-- **The volume sum vanishes on the boundary of the closed simplex.**
Each of the three degenerate faces kills it, via `Lob_pi_sub`. -/
theorem volChart_eq_zero_of_not_mem
    {p : ℝ × ℝ} (hp : p ∈ closedSimplex) (hnot : p ∉ angleSimplex) :
    volChart p = 0 := by
  obtain ⟨h1, h2, h3⟩ := hp
  simp only [angleSimplex, QOU.Core.AngleSimplex.angleSimplexR, Set.mem_setOf_eq, not_and_or,
    not_lt] at hnot
  unfold volChart
  rcases hnot with h | h | h
  · -- α = 0
    have hα : p.1 = 0 := le_antisymm h h1
    rw [hα, Lob_zero, show Real.pi - 0 - p.2 = Real.pi - p.2 by ring, Lob_pi_sub]
    ring
  · -- β = 0
    have hβ : p.2 = 0 := le_antisymm h h2
    rw [hβ, Lob_zero, show Real.pi - p.1 - 0 = Real.pi - p.1 by ring, Lob_pi_sub]
    ring
  · -- α + β = π, so γ = 0
    have hsum : p.1 + p.2 = Real.pi := le_antisymm h3 h
    have hγ : Real.pi - p.1 - p.2 = 0 := by linarith
    have hβ : p.2 = Real.pi - p.1 := by linarith
    rw [hγ, Lob_zero, hβ, Lob_pi_sub]
    ring

end IdealTetrahedronConcavity

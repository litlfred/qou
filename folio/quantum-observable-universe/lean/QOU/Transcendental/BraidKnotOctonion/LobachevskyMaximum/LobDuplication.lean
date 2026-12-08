import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi

/-!
# `LobachevskyMaximum`, step 4 of 17: `Lob_duplication`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 Lob_duplication
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- **The duplication identity `Λ(2a) = 2Λ(a) + 2Λ(a + π/2)`.**

This is the `n = 2` case of Milnor's multiplication identity, and the exact
substitution his orthoscheme computation makes to collapse
`(Λ(π/2 + a) + Λ(2a) + Λ(π/2 - a) - Λ(0))/4` to `Λ(a)/2`.

Proof: `Cl_2_duplication` at `θ = 2a` gives `Cl₂(4a) = 2Cl₂(2a) - 2Cl₂(π - 2a)`,
and `Cl_2_two_pi_sub` at `π - 2a` gives `Cl₂(π + 2a) = -Cl₂(π - 2a)`, which is
precisely the term needed to match. -/
theorem Lob_duplication (a : ℝ) :
    Lob (2 * a) = 2 * Lob a + 2 * Lob (a + Real.pi / 2) := by
  unfold Lob
  have hdup : Cl_2 (2 * (2 * a)) = 2 * Cl_2 (2 * a) - 2 * Cl_2 (Real.pi - 2 * a) :=
    Cl_2_duplication (2 * a)
  have hrefl : Cl_2 (2 * Real.pi - (Real.pi - 2 * a)) = -Cl_2 (Real.pi - 2 * a) :=
    QOU.Knot.Cl_2_two_pi_sub (Real.pi - 2 * a)
  have hsimp : 2 * Real.pi - (Real.pi - 2 * a) = 2 * (a + Real.pi / 2) := by ring
  rw [hsimp] at hrefl
  rw [hdup, hrefl]
  ring

end IdealTetrahedronConcavity

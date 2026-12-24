import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.ContinuousLob

/-!
# `LobachevskyMaximum`, step 2 of 17: `Lob_pi_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 Lob_pi_sub
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-- **`Λ(π - t) = -Λ(t)`** -- antisymmetry about `π/2`, from `Cl₂`'s
antisymmetry about `π`.  This is what makes the volume sum vanish on every
degenerate face of the simplex. -/
theorem Lob_pi_sub (t : ℝ) : Lob (Real.pi - t) = -Lob t := by
  unfold Lob
  rw [show 2 * (Real.pi - t) = 2 * Real.pi - 2 * t by ring, QOU.Knot.Cl_2_two_pi_sub]
  ring

end IdealTetrahedronConcavity

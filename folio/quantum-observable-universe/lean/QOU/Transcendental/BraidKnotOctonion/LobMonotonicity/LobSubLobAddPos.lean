import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity.StrictAntiOnLob
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `LobMonotonicity`, step 4 of 9: `Lob_sub_Lob_add_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.LobMonotonicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Lob_sub_Lob_add_pos
-/


namespace QOU.Archimedean.LobMonotonicity

open Real Set QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- The form the chord argument consumes: folding an obtuse angle with
`Lob_pi_sub` turns the sum into a difference, and this makes it positive. -/
theorem Lob_sub_Lob_add_pos {a c : ℝ}
    (ha : π / 6 < a) (hc : 0 < c) (hac : a + c < 5 * π / 6) :
    0 < Lob a - Lob (a + c) := by
  have hlt : Lob (a + c) < Lob a :=
    strictAntiOn_Lob ⟨le_of_lt ha, by linarith⟩
      ⟨by linarith, le_of_lt hac⟩ (by linarith)
  linarith


end QOU.Archimedean.LobMonotonicity

import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `LobMonotonicity`, step 2 of 9: `deriv_Lob_neg`

Split from `QOU.Transcendental.BraidKnotOctonion.LobMonotonicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_Lob_neg
-/


namespace QOU.Archimedean.LobMonotonicity

open Real Set QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- `Λ′(t) < 0` on `(π/6, 5π/6)`. -/
theorem deriv_Lob_neg {t : ℝ} (h0 : π / 6 < t) (h1 : t < 5 * π / 6) :
    deriv Lob t < 0 := by
  have hpi := Real.pi_pos
  have hd := QOU.Knot.Rivin.hasDerivAt_Lob (t := t) (by linarith) (by linarith)
  rw [hd.deriv]
  have := one_lt_two_mul_sin h0 h1
  have : 0 < Real.log (2 * Real.sin t) := Real.log_pos this
  linarith


end QOU.Archimedean.LobMonotonicity

import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity.DerivLobNeg
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `LobMonotonicity`, step 3 of 9: `strictAntiOn_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.LobMonotonicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strictAntiOn_Lob
-/


namespace QOU.Archimedean.LobMonotonicity

open Real Set QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- **`Λ` is strictly decreasing on `[π/6, 5π/6]`.**

This is the fact `qou-52ch`'s chord argument needs, and it is a statement about
the SIGN of `Λ′`, never about a value of `Λ`. -/
theorem strictAntiOn_Lob :
    StrictAntiOn Lob (Icc (π / 6) (5 * π / 6)) := by
  refine strictAntiOn_of_deriv_neg (convex_Icc _ _)
    (QOU.Knot.FigureEightVolume.continuous_Lob.continuousOn) ?_
  intro x hx
  rw [interior_Icc] at hx
  exact deriv_Lob_neg hx.1 hx.2


end QOU.Archimedean.LobMonotonicity

import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity.LobPiDivTwo
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `LobMonotonicity`, step 6 of 9: `concaveOn_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.LobMonotonicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 concaveOn_Lob
-/


namespace QOU.Archimedean.LobMonotonicity

open Real Set QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


open Real Set in
/-- **`Λ` is concave on `[0, π/2]`** — from `Λ'' = −cot < 0` on the interior,
which the corpus already proves (`deriv_deriv_Lob_neg`). -/
theorem concaveOn_Lob : ConcaveOn ℝ (Icc 0 (π / 2)) Lob := by
  have hpi := Real.pi_pos
  have hint : interior (Icc (0:ℝ) (π / 2)) = Ioo 0 (π / 2) := interior_Icc
  refine concaveOn_of_deriv2_nonpos (convex_Icc _ _)
    QOU.Knot.FigureEightVolume.continuous_Lob.continuousOn ?_ ?_ ?_
  · rw [hint]
    intro x hx
    exact (QOU.Archimedean.differentiableAt_Lob hx.1
      (by linarith [hx.2])).differentiableWithinAt
  · rw [hint]
    intro x hx
    exact (QOU.Archimedean.hasDerivAt_deriv_Lob hx.1
      (by linarith [hx.2])).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [hint] at hx
    simpa [Function.iterate_succ] using
      (QOU.Archimedean.deriv_deriv_Lob_neg hx.1 hx.2).le


end QOU.Archimedean.LobMonotonicity

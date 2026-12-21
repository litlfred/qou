import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.BlochWignerLobExp
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `KummerUnitCircle`, step 9 of 9: `tetAngles_exp_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetAngles_exp_sum
-/


namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky


/-- The angles really do sum to `π`, as `tetAngles_sum_eq_pi` requires — recorded
as an independent check that the three computations above are mutually
consistent rather than three separate slips. -/
theorem tetAngles_exp_sum {θ : ℝ} (h0 : 0 < θ) (h1 : θ < π) :
    tetAngle₁ (Complex.exp ((θ : ℂ) * Complex.I))
      + tetAngle₂ (Complex.exp ((θ : ℂ) * Complex.I))
      + tetAngle₃ (Complex.exp ((θ : ℂ) * Complex.I)) = π := by
  rw [tetAngle₁_exp h0 h1, tetAngle₂_exp h0 h1, tetAngle₃_exp h0 h1]; ring


end QOU.Knot.Kummer

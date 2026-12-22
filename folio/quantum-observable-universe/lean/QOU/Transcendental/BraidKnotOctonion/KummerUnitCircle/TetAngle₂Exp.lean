import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAngle₁Exp
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `KummerUnitCircle`, step 5 of 9: `tetAngle₂_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetAngle₂_exp
-/


namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky


theorem tetAngle₂_exp {θ : ℝ} (h0 : 0 < θ) (h1 : θ < π) :
    tetAngle₂ (Complex.exp ((θ : ℂ) * Complex.I)) = (π - θ) / 2 := by
  unfold tetAngle₂
  have harg := arg_one_sub_exp h0 h1
  have hne : Complex.arg (1 - Complex.exp ((θ : ℂ) * Complex.I)) ≠ π := by
    rw [harg]; intro h; linarith [Real.pi_pos]
  rw [one_div, Complex.arg_inv, if_neg hne, harg]
  ring


end QOU.Knot.Kummer

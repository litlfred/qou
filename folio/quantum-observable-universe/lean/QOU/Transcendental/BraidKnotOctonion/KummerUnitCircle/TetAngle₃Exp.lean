import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAngle₂Exp
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `KummerUnitCircle`, step 6 of 9: `tetAngle₃_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetAngle₃_exp
-/


namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky


theorem tetAngle₃_exp {θ : ℝ} (h0 : 0 < θ) (h1 : θ < π) :
    tetAngle₃ (Complex.exp ((θ : ℂ) * Complex.I)) = (π - θ) / 2 := by
  unfold tetAngle₃
  have hz : Complex.exp ((θ : ℂ) * Complex.I) ≠ 0 := Complex.exp_ne_zero _
  have hinv : 1 - 1 / Complex.exp ((θ : ℂ) * Complex.I)
      = (starRingEnd ℂ) (1 - Complex.exp ((θ : ℂ) * Complex.I)) := by
    rw [map_sub, map_one, ← Complex.exp_conj]
    simp [Complex.conj_ofReal, Complex.exp_neg]
  have harg := arg_one_sub_exp h0 h1
  have hne : Complex.arg (1 - Complex.exp ((θ : ℂ) * Complex.I)) ≠ π := by
    rw [harg]; intro h; linarith [Real.pi_pos]
  rw [hinv, Complex.arg_conj, if_neg hne, harg]
  ring


end QOU.Knot.Kummer

import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.OneSubExpMulI
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `KummerUnitCircle`, step 3 of 9: `arg_one_sub_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_one_sub_exp
-/


namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky


/-- `arg (1 − e^{iθ}) = (θ − π)/2` for `θ ∈ (0, π)`. -/
theorem arg_one_sub_exp {θ : ℝ} (h0 : 0 < θ) (h1 : θ < π) :
    Complex.arg (1 - Complex.exp ((θ : ℂ) * Complex.I)) = (θ - π) / 2 := by
  have hpos : 0 < 2 * Real.sin (θ / 2) := by
    have : 0 < Real.sin (θ / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith [Real.pi_pos])
    linarith
  rw [one_sub_exp_mul_I, Complex.arg_real_mul _ hpos]
  exact arg_exp_mul_I ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩


end QOU.Knot.Kummer

import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.ArgOneSubExp
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `KummerUnitCircle`, step 4 of 9: `tetAngle₁_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tetAngle₁_exp
-/


namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky


/-! ### The three tetrahedron angles on the unit circle -/

theorem tetAngle₁_exp {θ : ℝ} (h0 : 0 < θ) (h1 : θ < π) :
    tetAngle₁ (Complex.exp ((θ : ℂ) * Complex.I)) = θ :=
  arg_exp_mul_I ⟨by linarith [Real.pi_pos], le_of_lt h1⟩


end QOU.Knot.Kummer

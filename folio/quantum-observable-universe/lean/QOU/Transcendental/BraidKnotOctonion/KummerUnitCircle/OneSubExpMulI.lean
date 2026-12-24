import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `KummerUnitCircle`, step 2 of 9: `one_sub_exp_mul_I`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_sub_exp_mul_I
-/


namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky


/-- **The half-angle factorisation.**  `1 − e^{iθ} = 2 sin(θ/2) · e^{i(θ−π)/2}`.

This is the whole geometric content: the modulus `2 sin(θ/2)` is positive on
`(0, 2π)` and the phase `(θ−π)/2` lands in `(−π/2, 0)`, so the argument of
`1 − e^{iθ}` is `(θ−π)/2` on the nose, with no branch ambiguity. -/
theorem one_sub_exp_mul_I (θ : ℝ) :
    1 - Complex.exp ((θ : ℂ) * Complex.I)
      = ((2 * Real.sin (θ / 2) : ℝ) : ℂ)
        * Complex.exp ((((θ - π) / 2 : ℝ) : ℂ) * Complex.I) := by
  have hc : Real.cos ((θ - π) / 2) = Real.sin (θ / 2) := by
    rw [show (θ - π) / 2 = θ / 2 - π / 2 by ring, Real.cos_sub_pi_div_two]
  have hs : Real.sin ((θ - π) / 2) = -Real.cos (θ / 2) := by
    rw [show (θ - π) / 2 = θ / 2 - π / 2 by ring, Real.sin_sub_pi_div_two]
  have hcos : Real.cos θ = 1 - 2 * Real.sin (θ / 2) ^ 2 := by
    have h2 := Real.cos_two_mul (θ / 2)
    rw [show 2 * (θ / 2) = θ by ring] at h2
    nlinarith [Real.sin_sq_add_cos_sq (θ / 2)]
  have hsin : Real.sin θ = 2 * Real.sin (θ / 2) * Real.cos (θ / 2) := by
    have h2 := Real.sin_two_mul (θ / 2)
    rw [show 2 * (θ / 2) = θ by ring] at h2
    exact h2
  rw [Complex.exp_mul_I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    ← Complex.ofReal_cos, ← Complex.ofReal_sin, hc, hs, hcos, hsin]
  push_cast
  ring


end QOU.Knot.Kummer

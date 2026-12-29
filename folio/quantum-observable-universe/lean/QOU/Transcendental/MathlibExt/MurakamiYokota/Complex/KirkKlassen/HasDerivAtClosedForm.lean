/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The derivative of the sum of two Rogers dilogarithms

Archimedean step: T3 `hasDerivAt_closedForm`
-/

set_option autoImplicit false

open Complex

namespace MathlibExt.MurakamiYokota

/-- The derivative of `S(u)`, written with logarithms `f` and `b` of the shapes and with two
functions `L₁`, `L₂` in the place of the dilogarithms. -/
theorem hasDerivAt_closedForm {f b L₁ L₂ : ℂ → ℂ} {p q r₁ r₂ u : ℂ} (hf : HasDerivAt f p u)
    (hb : HasDerivAt b q u) (h1 : HasDerivAt L₁ r₁ u) (h2 : HasDerivAt L₂ r₂ u) :
    HasDerivAt (fun t => 1 / 2 * ((-t - f t) * b t) + L₁ t + 1 / 2 * ((-t - b t) * (f t - t)) +
        L₂ t + Real.pi * I * t / 2 - Real.pi ^ 2 / 6 + Real.pi * I * t +
        t * (2 * f t + 2 * (2 * b t + t) + 2 * Real.pi * I) / 4)
      (1 / 2 * ((-1 - p) * b u + (-u - f u) * q) + r₁ +
        1 / 2 * ((-1 - q) * (f u - u) + (-u - b u) * (p - 1)) + r₂ + Real.pi * I / 2 +
        Real.pi * I + ((2 * f u + 2 * (2 * b u + u) + 2 * Real.pi * I) +
          u * (2 * p + 2 * (2 * q + 1))) / 4) u := by
  have hi := hasDerivAt_id' u
  have a1 := ((((hasDerivAt_neg' u).sub hf).mul hb).const_mul (1 / 2)).add h1
  have a2 := (a1.add ((((hasDerivAt_neg' u).sub hb).mul (hf.sub hi)).const_mul (1 / 2))).add h2
  have a3 := ((a2.add ((hi.const_mul ((Real.pi : ℂ) * I)).div_const 2)).sub_const
    ((Real.pi : ℂ) ^ 2 / 6)).add (hi.const_mul ((Real.pi : ℂ) * I))
  have a4 := a3.add ((hi.mul (((hf.const_mul 2).add (((hb.const_mul 2).add hi).const_mul
    2)).add_const (2 * (Real.pi : ℂ) * I))).div_const 4)
  refine a4.congr_deriv ?_
  simp only [Pi.add_apply, Pi.sub_apply]
  ring

end MathlibExt.MurakamiYokota

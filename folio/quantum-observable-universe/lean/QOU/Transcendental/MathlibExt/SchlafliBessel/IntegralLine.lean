/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine

/-!
# `integral_line`

Part of the proof of Johansson's Lemma 3.9: the contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `integral_line`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

/-- The integral of a derivative along a segment. -/
theorem integral_line {G G' : ℂ → ℂ} (hG : ∀ w, HasDerivAt G (G' w) w) (hc : Continuous G')
    (c ω : ℂ) (a b : ℝ) :
    ∫ x in a..b, G' (c + x * ω) * ω = G (c + b * ω) - G (c + a * ω) :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hasDerivAt_line hG c ω x)
    (Continuous.intervalIntegrable (by fun_prop) _ _)

end MathlibExt.BesselAiry

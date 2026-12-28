/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.QCalculus.LiOneOne.DilogSlope

/-!
# The derivative of the dilogarithm of an exponential

Archimedean step: T3 `hasDerivAt_dilog`
-/

set_option autoImplicit false

open Complex Filter Topology QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

/-- The derivative of `Li₂(e^{a(t)})` is `-log (1 - e^{a}) a'`. -/
theorem hasDerivAt_dilog {a : ℂ → ℂ} {a' u : ℂ} (ha : HasDerivAt a a' u)
    (hz : (exp (a u)).im ≠ 0) :
    HasDerivAt (fun t => cLiTwoExt (exp (a t))) (-log (1 - exp (a u)) * a') u := by
  obtain ⟨D, hD, h1, -⟩ := QOU.MathlibExt.exists_hasDerivAt_cLiTwoExt (z := exp (a u))
    (Or.inr (by simpa using hz))
  refine (hD.comp u ha.cexp).congr_deriv ?_
  rw [← h1]
  ring

end MathlibExt.MurakamiYokota

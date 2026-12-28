/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.EventuallyShapes
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.HasDerivAt

/-!
# The derivative of the Chern–Simons function near the complete structure

Archimedean step: T3 `eventually_hasDerivAt`
-/

set_option autoImplicit false

open Complex Filter Topology

namespace MathlibExt.MurakamiYokota

/-- For `u` near `0`: `S'(u) = πi + v/2`, and `CS_u` has the derivative `(v - u v')/4`. -/
theorem eventually_hasDerivAt : ∀ᶠ u : ℂ in 𝓝 0,
    DifferentiableAt ℂ longitudeC u ∧
    HasDerivAt chernSimonsS (Real.pi * I + longitudeC u / 2) u ∧
    HasDerivAt chernSimonsCS ((longitudeC u - u * deriv longitudeC u) / 4) u :=
  eventually_shapes.mono fun _ h => h.hasDerivAt

end MathlibExt.MurakamiYokota

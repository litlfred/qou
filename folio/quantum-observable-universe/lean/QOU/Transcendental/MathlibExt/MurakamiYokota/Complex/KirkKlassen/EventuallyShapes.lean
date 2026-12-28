/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.IsShapesOfReal

/-!
# The two ideal tetrahedra of the figure-eight knot near the complete structure

Archimedean step: T3 `eventually_shapes`
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

/-- For `u` near `0` the two tetrahedra satisfy their equations. -/
theorem eventually_shapes : ∀ᶠ u : ℂ in 𝓝 0, IsShapes u := by
  have h := (isShapes_ofReal (u := 0) (by rw [Real.cosh_zero]; norm_num)).2.eventually
  rwa [Complex.ofReal_zero] at h

end MathlibExt.MurakamiYokota

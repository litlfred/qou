import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.Defs

/-!
# The volume of a ball in hyperbolic 3-space: `antideriv`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume`.

Archimedean step: T3 `antideriv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.H3

lemma antideriv {t₀ C t : ℝ} (ht : t ≠ 0) :
    HasDerivAt (fun t => Real.pi * (-(2 * t₀ * C) * t⁻¹ - Real.log t + t₀ ^ 2 / 2 * (t ^ 2)⁻¹))
      (Real.pi * (2 * t * t₀ * C - t ^ 2 - t₀ ^ 2) * (t ^ 3)⁻¹) t := by
  have h1 := (hasDerivAt_inv ht).const_mul (-(2 * t₀ * C))
  have h2 := Real.hasDerivAt_log ht
  have h3 := ((hasDerivAt_pow 2 t).inv (pow_ne_zero 2 ht)).const_mul (t₀ ^ 2 / 2)
  convert ((h1.sub h2).add h3).const_mul Real.pi using 1
  field_simp
  ring

end QOU.FluidDynamics.H3

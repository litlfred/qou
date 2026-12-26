/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.LintegralCone

/-!
# Integration over a cone in the light cone

On `ℝ⁴` with the form `v₀ v₁ - v₂² - v₃²`, the integral of `exp (-form)` over a cone inside the positive light
cone is the integral of `t⁻³` over the points `(z, t)` of the upper half-space whose halfRay `(1, |z|² + t², z)` lies
in the cone (`lintegral_cone`).
-/

import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2

/-!
# The inclusion of the 3-sphere is differentiable

Archimedean step: T3 SU2Sphere.mdiff_coe
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem mdiff_coe : MDifferentiable (𝓡 3) 𝓘(ℝ, ℂ²) ((↑) : sphere (0 : ℂ²) 1 → ℂ²) :=
  (contMDiff_coe_sphere (m := ((⊤ : ℕ∞) : WithTop ℕ∞))).mdifferentiable (mod_cast le_top)

end SU2Sphere

import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.ContMDiffRow

/-!
# The first row is differentiable as a map to `ℂ²`

Archimedean step: T3 SU2Sphere.mdiff_row
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem mdiff_row : MDifferentiable (𝓡 3) 𝓘(ℝ, ℂ²) fun u : SU₂ => (homeo u : ℂ²) :=
  contMDiff_row.mdifferentiable (mod_cast le_top)

end SU2Sphere

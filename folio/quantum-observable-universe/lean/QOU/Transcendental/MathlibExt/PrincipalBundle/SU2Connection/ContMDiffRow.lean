import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.ContMDiffHomeo

/-!
# The first row is a smooth map to `ℂ²`

Archimedean step: T3 SU2Sphere.contMDiff_row
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem contMDiff_row : ContMDiff (𝓡 3) 𝓘(ℝ, ℂ²) ((⊤ : ℕ∞) : WithTop ℕ∞)
    fun u : SU₂ => (homeo u).1 :=
  contMDiff_coe_sphere.comp contMDiff_homeo

end SU2Sphere

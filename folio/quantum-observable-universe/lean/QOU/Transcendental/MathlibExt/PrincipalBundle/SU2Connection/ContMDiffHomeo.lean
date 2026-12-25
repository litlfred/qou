import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2

/-!
# The first row is a smooth map to the sphere

Archimedean step: T3 SU2Sphere.contMDiff_homeo
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem contMDiff_homeo : ContMDiff (𝓡 3) (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) homeo :=
  homeo.transport_contMDiff (𝓡 3) _

end SU2Sphere

import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2

/-!
# The inverse of the first row is smooth

Archimedean step: T3 SU2Sphere.contMDiff_homeo_symm
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem contMDiff_homeo_symm : ContMDiff (𝓡 3) (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) homeo.symm :=
  homeo.transport_contMDiff_symm (𝓡 3) _

end SU2Sphere

import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.ContMDiffHomeoSymm

/-!
# The inverse of the first row is differentiable

Archimedean step: T3 SU2Sphere.mdiff_homeo_symm
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem mdiff_homeo_symm : MDifferentiable (𝓡 3) (𝓡 3) homeo.symm :=
  contMDiff_homeo_symm.mdifferentiable (mod_cast le_top)

end SU2Sphere

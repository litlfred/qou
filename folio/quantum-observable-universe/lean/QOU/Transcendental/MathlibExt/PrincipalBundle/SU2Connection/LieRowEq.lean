import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieRow
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffHomeo
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffCoe

/-!
# The derivative of the first row factors through the sphere

Archimedean step: T3 SU2Sphere.lieRow_eq
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)
local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

theorem lieRow_eq (ξ : 𝔤) : lieRow ξ =
    mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) ((↑) : sphere (0 : ℂ²) 1 → ℂ²) (homeo 1)
      (mfderiv (𝓡 3) (𝓡 3) homeo 1 ξ) :=
  mfderiv_comp_apply (g := ((↑) : sphere (0 : ℂ²) 1 → ℂ²)) (1 : SU₂) (mdiff_coe _) (mdiff_homeo 1) ξ

end SU2Sphere

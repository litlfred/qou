import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2

/-!
# The first row of `SU(2)`, differentiated at the identity
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)
local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The derivative at `1` of the first row, along `ξ`. -/
noncomputable def lieRow : 𝔤 →L[ℝ] ℂ² :=
  mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) (fun u : SU₂ => (homeo u : ℂ²)) 1

end SU2Sphere

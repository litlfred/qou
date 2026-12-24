import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.RangeLieRow

/-!
# The diagonal part of the Lie algebra of `SU(2)` is imaginary

Archimedean step: T3 SU2Sphere.re_lieRow
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

theorem re_lieRow (ξ : 𝔤) : (lieRow ξ 0).re = 0 := (range_lieRow _).1 ⟨ξ, rfl⟩

end SU2Sphere

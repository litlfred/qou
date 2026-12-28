import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.HomeoZero

/-!
# The second coordinate of the homeomorphism

Archimedean step: T3 SU2Sphere.homeo_one
-/

set_option autoImplicit false

open Set Topology Filter Metric

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem homeo_one (u : SU₂) : (homeo u).1 1 = (toSL2 u).b := rfl

end SU2Sphere

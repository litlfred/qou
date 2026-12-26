import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2

/-!
# The first row of the identity

Archimedean step: T3 SU2Sphere.homeo_one_row
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem homeo_one_row : (homeo 1).1 0 = 1 ∧ (homeo 1).1 1 = 0 := by
  rw [homeo_zero, homeo_one, map_one]; exact ⟨rfl, rfl⟩

end SU2Sphere

import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.ContinuousRow

/-!
# `SU(2)` is homeomorphic to the unit sphere of `ℂ²`

Archimedean step: T3 SU2Sphere.homeo_zero
-/

set_option autoImplicit false

open Set Topology Filter Metric

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- **`SU(2)` is the unit sphere of `ℂ²`**, through the first row. -/
noncomputable def homeo : SU₂ ≃ₜ sphere (0 : ℂ²) 1 :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective row row_bijective) continuous_row

theorem homeo_zero (u : SU₂) : (homeo u).1 0 = (toSL2 u).a := rfl

end SU2Sphere

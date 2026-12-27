import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.RowBijective

/-!
# The first row is continuous

Archimedean step: T3 SU2Sphere.continuous_row
-/

set_option autoImplicit false

open Set Topology Filter Metric

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem continuous_row : Continuous row := by
  refine Continuous.subtype_mk ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)) _
  fin_cases i
  · exact isSU2.cont_a
  · exact isSU2.cont_b

end SU2Sphere

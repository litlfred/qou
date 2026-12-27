import QOU.Transcendental.Representations.SU2Group
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.MemSphereIff

/-!
# The first row is a bijection from `SU(2)` to the unit sphere

Archimedean step: T3 SU2Sphere.row_bijective
-/

set_option autoImplicit false

open Set Topology Filter Metric

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- The first row of an element of `SU(2)`. -/
def row (u : SU₂) : sphere (0 : ℂ²) 1 := ⟨!₂[(toSL2 u).a, (toSL2 u).b], (mem_sphere_iff _).2 (by
  have hd := (toSL2 u).det
  rw [(isSU2.mem u).1, (isSU2.mem u).2] at hd
  change (toSL2 u).a * star (toSL2 u).a + (toSL2 u).b * star (toSL2 u).b = 1
  linear_combination hd)⟩

theorem row_bijective : Function.Bijective row := by
  constructor
  · intro u v h
    have ha : (toSL2 u).a = (toSL2 v).a := congrArg (fun z : sphere (0 : ℂ²) 1 => z.1 0) h
    have hb : (toSL2 u).b = (toSL2 v).b := congrArg (fun z : sphere (0 : ℂ²) 1 => z.1 1) h
    refine isSU2.inj (SL2.ext ha hb ?_ ?_)
    · rw [(isSU2.mem u).2, (isSU2.mem v).2, hb]
    · rw [(isSU2.mem u).1, (isSU2.mem v).1, ha]
  · intro z
    obtain ⟨u, hu⟩ := isSU2.surj ⟨z.1 0, z.1 1, -star (z.1 1), star (z.1 0), by
      linear_combination (mem_sphere_iff z.1).1 z.2⟩ ⟨rfl, rfl⟩
    refine ⟨u, Subtype.ext ?_⟩
    ext i
    fin_cases i
    · exact congrArg SL2.a hu
    · exact congrArg SL2.b hu

end SU2Sphere

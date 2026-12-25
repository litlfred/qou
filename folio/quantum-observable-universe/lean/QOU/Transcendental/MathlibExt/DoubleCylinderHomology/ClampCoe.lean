import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.MemRangeInr

/-!
# DoubleCylinderHomology: `clamp_coe`

* `clamp`: the projection of the real line to the interval.
* `clamp_coe`

Archimedean step: T3 `clamp_coe`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- The projection of the real line to the interval. -/
noncomputable def clamp : C(ℝ, I) := ⟨Set.projIcc 0 1 zero_le_one, continuous_projIcc⟩

theorem clamp_coe (t : I) : clamp t = t := Set.projIcc_val (zero_le_one' ℝ) t

end TopCat.doubleCylinder

import QOU.MathlibExt.DoubleCylinderHomology.CoeClamp

/-!
# DoubleCylinderHomology: `down_apply`

* `down`: pushes the lower part of the interval to `0`.
* `up`: pushes the upper part of the interval to `1`.
* `mid`: pushes the middle part of the interval to `1 / 2`.
* `down_apply`

Archimedean step: T3 `down_apply`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- Pushes the lower part of the interval to `0`. -/
noncomputable def down : C(I × I, I) :=
  clamp.comp ⟨fun w => (1 + 2 * (w.1 : ℝ)) * w.2 - 2 * w.1, by fun_prop⟩

/-- Pushes the upper part of the interval to `1`. -/
noncomputable def up : C(I × I, I) :=
  clamp.comp ⟨fun w => (1 + 2 * (w.1 : ℝ)) * w.2, by fun_prop⟩

/-- Pushes the middle part of the interval to `1 / 2`. -/
noncomputable def mid : C(I × I, I) :=
  clamp.comp ⟨fun w => (1 - (w.1 : ℝ)) * w.2 +
    w.1 * (min (3 * (w.2 : ℝ)) (1 / 2) + max 0 (3 * (w.2 : ℝ) - 5 / 2)), by fun_prop⟩

theorem down_apply (s t : I) : down (s, t) = clamp ((1 + 2 * (s : ℝ)) * t - 2 * s) := rfl

end TopCat.doubleCylinder

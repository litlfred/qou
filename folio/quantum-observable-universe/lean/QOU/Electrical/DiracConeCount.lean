import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination

/-!
# Four Dirac cones: `e²/(16ħ)` each give `e²/(4ħ)`

Division-free: if one cone contributes `c` with `16 ħ c = e²`, four cones
contribute `4c` with `4 ħ (4c) = e²`, which is the `DiracConeKubo` relation.
The per-cone relation is a premise, not derived here.
-/

namespace MathlibExt.Electrical.DiracConeCount

variable {R : Type*} [CommRing R]

theorem four_cones (e ħ c : R) (h : 16 * ħ * c = e ^ 2) :
    4 * ħ * (4 * c) = e ^ 2 := by
  linear_combination h

end MathlibExt.Electrical.DiracConeCount

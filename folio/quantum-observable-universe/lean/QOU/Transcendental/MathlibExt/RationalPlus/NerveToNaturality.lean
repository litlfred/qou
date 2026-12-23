import QOU.Transcendental.MathlibExt.RationalPlus.HmapNerveToBijective2

/-!
# RationalPlus: `nerveTo_naturality`

* `nerveTo_naturality`

Archimedean step: T3 `nerveTo_naturality`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace plusSpace

open TopCat

variable (k : Type u) [CommRing k] (P : Type u) [Group P]

variable {P} in
theorem nerveTo_naturality {P' : Type u} [Group P'] (f : P →* P') :
    nmap f ≫ nerveTo P' = nerveTo P ≫ toSSet.map (map f) := by
  have h := sSetTopAdj.unit.naturality (nmap f)
  rw [nerveTo, nerveTo, Category.assoc, ← Functor.map_comp, incl_map, Functor.map_comp,
    ← Category.assoc, ← Category.assoc]
  exact congrArg (· ≫ toSSet.map (incl P')) h

end plusSpace

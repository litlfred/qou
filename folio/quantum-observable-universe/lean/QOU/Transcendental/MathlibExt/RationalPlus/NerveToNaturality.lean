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
  have h' : toSSet.map (incl P) ≫ toSSet.map (map f) =
      toSSet.map (toTop.map (nmap f)) ≫ toSSet.map (incl P') :=
    (toSSet.map_comp _ _).symm.trans
      ((congrArg (fun g => toSSet.map g) (incl_map f)).trans (toSSet.map_comp _ _))
  exact (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ toSSet.map (incl P')) h).trans
    ((Category.assoc _ _ _).trans ((congrArg (sSetTopAdj.unit.app _ ≫ ·) h'.symm).trans
      (Category.assoc _ _ _).symm)))

end plusSpace

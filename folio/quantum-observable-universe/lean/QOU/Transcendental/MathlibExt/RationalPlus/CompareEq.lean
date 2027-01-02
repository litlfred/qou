import QOU.MathlibExt.RationalPlus.IsConnectedAtSingVertex

/-!
# RationalPlus: `compare_eq`

* `nerveTo`: the map from the nerve of the kernel of `π` to the singular simplicial set of the
  covering.
* `compare_eq`

Archimedean step: T3 `compare_eq`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace TopCat.coneCover

variable (k : Type u) [CommRing k] {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The map from the nerve of the kernel of `π` to the singular simplicial set of the covering. -/
noncomputable def nerveTo : N π.ker ⟶ toSSet.obj (coneCover a h) :=
  sSetTopAdj.unit.app _ ≫ toSSet.map (toTop.map (SSet.nerveCover.ofKer π)) ≫ toSSet.map (incl a h)

theorem compare_eq : compare k a h = (nerveIso k π.ker).inv ≫ (SSet.chains k).map (nerveTo a h) := by
  refine Eq.trans ?_ (congrArg ((nerveIso k π.ker).inv ≫ ·)
    (((SSet.chains k).map_comp _ _).trans
      (congrArg ((SSet.chains k).map (sSetTopAdj.unit.app _) ≫ ·) ((SSet.chains k).map_comp _ _))).symm)
  exact Category.assoc _ _ _

end TopCat.coneCover

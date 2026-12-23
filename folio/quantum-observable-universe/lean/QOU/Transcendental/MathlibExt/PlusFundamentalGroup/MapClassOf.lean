import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.PiOneEquivClassOf

/-!
# PlusFundamentalGroup: `map_classOf`

* `map_classOf`

Archimedean step: T3 `map_classOf`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace plusSpace

open TopCat

theorem map_classOf {P P' : Type u} [Group P] [Group P'] (f : P →* P') (g : P) :
    HomotopyGroupFunctor.homotopyGroupMap (map f).hom (map_pt f) (classOf g) = classOf (f g) := by
  refine (piIso 0 (plusSpace P') (pt P')).eq_symm_apply.2 ((piIso_naturality (map f) (map_pt f) _).trans ?_)
  refine (congrArg _ ((piIso 0 (plusSpace P) (pt P)).apply_symm_apply _)).trans ?_
  refine (kanMap_mk _ _ _).trans (congrArg KanPi.mk (Subtype.ext (sing_ext fun t => ?_)))
  change map f (incl P (pointOf _ _)) = incl P' (pointOf _ _)
  refine (ConcreteCategory.congr_hom (incl_map f) _).trans (congrArg (incl P') ?_)
  refine (toTop_map_pointOf _ _ _).trans (congrArg (pointOf · _) (groupHomology.bar_injective ?_))
  refine (groupHomology.bar_map f _).trans (funext fun i => ?_)
  exact (congrArg f (congrFun ((groupHomology.barEquiv P 1).apply_symm_apply fun _ => g) i)).trans
    (congrFun ((groupHomology.barEquiv P' 1).apply_symm_apply fun _ => f g) i).symm

end plusSpace

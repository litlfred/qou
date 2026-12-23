import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.QuasiIsoToMiddle

/-!
# Homology of a double mapping cylinder

* `TopCat.doubleCylinder.quasiIso_incl`: if `g : X ⟶ V` is an isomorphism on homology, so is the
  inclusion of `Y` in the double mapping cylinder of `f : X ⟶ Y` and `g`. For `V` a point, this says
  that the mapping cone of `f` has the homology of `Y` if `X` has the homology of a point.

Archimedean step: T3 `quasiIso_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable (k : Type u) [Ring k]

/-- **If `g : X ⟶ V` is an isomorphism on homology, so is the inclusion of `Y` in the double mapping
cylinder of `f : X ⟶ Y` and `g`.** -/
theorem quasiIso_incl (hg : QuasiIso ((chains k).map g)) : QuasiIso ((chains k).map (incl f g)) := by
  let i := subMap (Set.inter_subset_right : lower f g ∩ upper f g ⊆ upper f g)
  have a := quasiIso_toMiddle f g k
  have b := quasiIso_toUpper f g k
  have h2 : (toMiddle f g ≫ i).hom.Homotopic (g ≫ toUpper f g).hom := by
    let c : C(I × X, upper f g) := ⟨fun w => ⟨cyl f g (w.2, up (w.1, half)),
        lt_of_lt_of_le (show (1 / 3 : ℝ) < half by norm_num [half]) (Subtype.coe_le_coe.mpr
          ((le_up _ _).trans_eq (height_cyl f g (w.2, up (w.1, half))).symm))⟩,
      ((cyl f g).hom.continuous.comp (by fun_prop : Continuous fun w : I × X =>
        (w.2, up (w.1, half)))).subtype_mk _⟩
    refine ⟨{ c with
      map_zero_left := fun x => Subtype.ext (congrArg (fun t => cyl f g (x, t)) (up_zero_left half))
      map_one_left := fun x => Subtype.ext ((congrArg (fun t => cyl f g (x, t))
        (up_one_left (by norm_num [half]))).trans (cyl_one_apply f g x)) }⟩
  have c : QuasiIso ((chains k).map i) := by
    have h : QuasiIso ((chains k).map (toMiddle f g) ≫ (chains k).map i) := by
      have h : QuasiIso ((chains k).map (g ≫ toUpper f g)) := by
        rw [Functor.map_comp]; infer_instance
      rw [quasiIso_iff] at h ⊢
      intro n
      have h := h n
      rw [quasiIsoAt_iff_isIso_homologyMap] at h ⊢
      rw [← Functor.map_comp, homologyMap_eq_of_homotopic h2]
      exact h
    exact quasiIso_of_comp_left ((chains k).map (toMiddle f g)) _ (hφφ' := h)
  have := mono_chains (k := k) i (Set.inclusion_injective Set.inter_subset_right)
  have := mono_chains (k := k) (subι (lower f g)) Subtype.val_injective
  have d := quasiIso_of_relIso (relIso_excision (k := k) (lower f g) (upper f g) (by
    rw [(isOpen_lower f g).interior_eq, (isOpen_upper f g).interior_eq, lower_union_upper])) c
  have := quasiIso_toLower f g k
  have e : (chains k).map (incl f g) =
      (chains k).map (toLower f g) ≫ (chains k).map (subι (lower f g)) := by
    rw [← Functor.map_comp]; rfl
  rw [e]
  infer_instance

end TopCat.doubleCylinder

import QOU.Transcendental.MathlibExt.ConeCovering.IsQuotientMapProj

/-!
# ConeCovering: `deck_label`

* `label`: the labels, as a map to the realization of the simplicial set of tuples in `Q`.
* `deck_label`

Archimedean step: T3 `deck_label`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

namespace coneCover

/-- The labels, as a map to the realization of the simplicial set of tuples in `Q`. -/
noncomputable def label : coneCover a h ⟶ toTop.obj (indiscrete Q) :=
  doubleCylinder.desc _ _
    (ofHom ⟨fun z : toTop.obj (copies Q (nerve (SingleObj A))) × I =>
      toTop.map (copies.label Q _) z.1,
        (toTop.map (copies.label Q _)).hom.continuous.comp continuous_fst⟩)
    (toTop.map (nerveCover.label π)) (toTop.map (copies.label Q _))
    ((congrArg toTop.map (nerveCover.lift_label a h)).symm.trans (toTop.map_comp _ _))
    ((congrArg toTop.map (copies.map_label (toPoint _))).symm.trans (toTop.map_comp _ _))

theorem deck_label (s : Q) (p : coneCover a h) :
    label a h (act (deck a h s) p) = toTop.map (indiscrete.map (· * s⁻¹)) (label a h p) := by
  have push {K : SSet.{u}} (ρ : K ⟶ K) (l : K ⟶ indiscrete Q)
      (e : ρ ≫ l = l ≫ indiscrete.map (· * s⁻¹)) (x : toTop.obj K) :
      toTop.map l (toTop.map ρ x) = toTop.map (indiscrete.map (· * s⁻¹)) (toTop.map l x) :=
    ConcreteCategory.congr_hom ((toTop.map_comp ρ l).symm.trans
      ((congrArg toTop.map e).trans (toTop.map_comp _ _))) x
  have cyl (x t) : label a h (doubleCylinder.cyl _ _ (x, t)) = toTop.map (copies.label Q _) x :=
    ConcreteCategory.congr_hom (doubleCylinder.cyl_desc (left a h) (right Q A) ..) (x, t)
  have incl (y) : label a h (doubleCylinder.incl _ _ y) = toTop.map (nerveCover.label π) y :=
    ConcreteCategory.congr_hom (doubleCylinder.incl_desc (left a h) (right Q A) ..) y
  have inr (v) : label a h (doubleCylinder.inr _ _ v) = toTop.map (copies.label Q _) v :=
    ConcreteCategory.congr_hom (doubleCylinder.inr_desc (left a h) (right Q A) ..) v
  rcases doubleCylinder.exists_point _ _ p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · refine (congrArg (label a h) (doubleCylinder.map_cyl_apply _ _ _ (deck_left a h s) (deck_right s) x t)).trans ?_
    refine Eq.trans ((cyl _ _).trans ?_) (congrArg _ (cyl _ _)).symm
    exact (push _ _ (copies.deck_label s) x)
  · refine (congrArg (label a h) (doubleCylinder.map_incl_apply _ _ _ (deck_left a h s) (deck_right s) y)).trans ?_
    refine Eq.trans ((incl _).trans ?_) (congrArg _ (incl _)).symm
    exact (push _ _ (nerveCover.deck_label s) y)
  · refine (congrArg (label a h) (doubleCylinder.map_inr_apply _ _ _ (deck_left a h s) (deck_right s) v)).trans ?_
    refine Eq.trans ((inr _).trans ?_) (congrArg _ (inr _)).symm
    exact (push _ _ (copies.deck_label s) v)

end coneCover

end TopCat

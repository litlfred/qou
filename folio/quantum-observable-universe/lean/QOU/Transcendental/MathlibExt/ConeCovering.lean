import MathlibExt.NerveCover
import QOU.Transcendental.MathlibExt.DoubleCylinderCovering

/-!
# The covering of a mapping cone of classifying spaces

Let `a : A →* P` and `π : P →* Q` be homomorphisms with `π ∘ a = 1`. The mapping cone of `BA ⟶ BP` has
a covering with group `Q`: the covering of `BP` given by `π`, with a cone on each of the copies of
`BA` that lie over `BA`.

* `TopCat.coneCover a h`: the covering space, a double mapping cylinder.
* `TopCat.coneCover.isCoveringMap_proj`: the projection is a covering map.
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

/-- The map to the point. -/
def toPoint (K : SSet.{u}) : K ⟶ Δ[0] where
  app m _ := stdSimplex.const 0 0 m

theorem subsingleton_toTop_point : Subsingleton (toTop.{u}.obj Δ[0]) := by
  have : Subsingleton (TopCat.simplex.{u} 0) :=
    ⟨fun s t => (eq_bary s fun i j => by rw [Fin.subsingleton_one.elim i j]).trans
      (eq_bary t fun i j => by rw [Fin.subsingleton_one.elim i j]).symm⟩
  exact (TopCat.homeoOfIso (toTopStdSimplex.{u} 0)).toEquiv.subsingleton

variable {P Q : Type u} [Group P] [Group Q]

/-- The covering of the realization of the nerve. -/
theorem nerveCover.isCoveringMap_proj (π : P →* Q) : IsCoveringMap (toTop.map (nerveCover.proj π)) :=
  isCoveringMap_toTop nerveCover.proj_surjective nerveCover.proj_eq_iff (nerveCover.label π)
    (fun g d => d * g⁻¹) (fun _ hg _ h => hg (inv_eq_one.mp (mul_eq_left.mp h)))
    nerveCover.deck_label

/-- The trivial covering. -/
theorem copies.isCoveringMap_proj (Q : Type u) [Group Q] (K : SSet.{u}) :
    IsCoveringMap (toTop.map (copies.proj Q K)) :=
  isCoveringMap_toTop copies.proj_surjective copies.proj_eq_iff (copies.label Q K)
    (fun g d => d * g⁻¹) (fun _ hg _ h => hg (inv_eq_one.mp (mul_eq_left.mp h)))
    copies.deck_label

end SSet

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- The copies of `BA`, mapped to the covering of `BP`. -/
noncomputable abbrev coneCover.left :
    toTop.obj (copies Q (nerve (SingleObj A))) ⟶ toTop.obj (nerveCover π) :=
  toTop.map (nerveCover.lift a h)

/-- The copies of `BA`, mapped to the cone points. -/
noncomputable abbrev coneCover.right (Q A : Type u) [Group A] :
    toTop.obj (copies Q (nerve (SingleObj A))) ⟶ toTop.obj (copies Q Δ[0]) :=
  toTop.map (copies.map Q (toPoint _))

/-- The covering of the mapping cone of `BA ⟶ BP`. -/
noncomputable def coneCover : TopCat.{u} :=
  doubleCylinder (coneCover.left a h) (coneCover.right Q A)

namespace coneCover

theorem comm_left : toTop.map (copies.proj Q (nerve (SingleObj A))) ≫ classifyingSpace.map a =
    left a h ≫ toTop.map (nerveCover.proj π) := by
  rw [← Functor.map_comp, nerveCover.lift_proj, Functor.map_comp]; rfl

/-- The projection to the mapping cone. -/
noncomputable def proj : coneCover a h ⟶ mappingCone (classifyingSpace.map a) :=
  doubleCylinder.map (toTop.map (copies.proj Q _)) (toTop.map (nerveCover.proj π))
    (terminal.from _) (comm_left a h) (Subsingleton.elim _ _)

theorem deck_left (s : Q) : toTop.map (copies.deck Q (nerve (SingleObj A)) s) ≫ left a h =
    left a h ≫ toTop.map (nerveCover.deck π s) :=
  (toTop.map_comp _ _).symm.trans ((congrArg toTop.map (nerveCover.deck_lift a h s)).trans
    (toTop.map_comp _ _))

theorem deck_right (s : Q) : toTop.map (copies.deck Q (nerve (SingleObj A)) s) ≫ right Q A =
    right Q A ≫ toTop.map (copies.deck Q Δ[0] s) :=
  (toTop.map_comp _ _).symm.trans ((congrArg toTop.map (copies.deck_map s _)).trans
    (toTop.map_comp _ _))

/-- The action of `Q`. -/
noncomputable def deck : Q →* End (coneCover a h) :=
  doubleCylinder.deck ((toTop.mapEnd _).comp (copies.deck Q (nerve (SingleObj A))))
    ((toTop.mapEnd _).comp (nerveCover.deck π)) ((toTop.mapEnd _).comp (copies.deck Q Δ[0]))
    (deck_left a h) deck_right

theorem proj_eq_iff (p q : coneCover a h) : proj a h p = proj a h q ↔
    ∃ s, act (deck a h s) p = q := by
  refine doubleCylinder.map_eq_iff _ _ _ _ ?_ ?_ ?_ p q
  · exact toTop_map_eq_iff copies.proj_surjective copies.proj_eq_iff
  · exact toTop_map_eq_iff nerveCover.proj_surjective nerveCover.proj_eq_iff
  · intro x y
    refine Iff.trans ?_ (toTop_map_eq_iff copies.proj_surjective copies.proj_eq_iff x y)
    exact iff_of_true ((homeoOfIso terminalIsoPUnit).injective rfl)
      (subsingleton_toTop_point.elim _ _)

theorem isQuotientMap_proj : IsQuotientMap (proj a h) := by
  have c := copies.isCoveringMap_proj Q (nerve (SingleObj A))
  refine doubleCylinder.isQuotientMap_map _ _ (surjective_toTop_map copies.proj_surjective)
    c.isOpenMap (isQuotientMap_toTop_map nerveCover.proj_surjective) ?_
  have : Subsingleton (⊤_ TopCat.{u} : TopCat.{u}) :=
    ⟨fun _ _ => (homeoOfIso terminalIsoPUnit).injective rfl⟩
  have : DiscreteTopology (⊤_ TopCat.{u} : TopCat.{u}) := Subsingleton.discreteTopology
  refine isQuotientMap_iff.mpr ⟨fun p => ?_, fun U => ⟨fun hU => hU.preimage
    (terminal.from (toTop.obj (copies Q Δ[0]))).hom.continuous, fun _ => isOpen_discrete U⟩⟩
  obtain ⟨x⟩ : Nonempty (toTop.obj (copies Q (Δ[0] : SSet.{u}))) :=
    ⟨vertex _ ((1 : Q), stdSimplex.const 0 0 _)⟩
  exact ⟨x, Subsingleton.elim _ _⟩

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

theorem exists_isOpen (p : coneCover a h) : ∃ U : Set (coneCover a h), IsOpen U ∧ p ∈ U ∧
    ∀ s : Q, s ≠ 1 → ∀ q ∈ U, act (deck a h s) q ∉ U := by
  obtain ⟨U, hU, hp, H⟩ := exists_isOpen_disjoint (label a h p)
  refine ⟨label a h ⁻¹' U, hU.preimage (label a h).hom.continuous, hp, fun s hs q hq hq' => ?_⟩
  refine H (· * s⁻¹) (fun d e => hs (inv_eq_one.mp (mul_eq_left.mp e))) _ hq ?_
  exact (deck_label a h s q) ▸ hq'

/-- **The projection to the mapping cone is a covering map.** -/
theorem isCoveringMap_proj : IsCoveringMap (proj a h) := by
  letI : MulAction Q (coneCover a h) :=
    { smul := fun s => act (deck a h s)
      one_smul := fun x => by
        change act (deck a h 1) x = x
        rw [map_one]; rfl
      mul_smul := fun s t x => by
        change act (deck a h (s * t)) x = _
        rw [map_mul]; rfl }
  haveI : ContinuousConstSMul Q (coneCover a h) :=
    ⟨fun s => (show coneCover a h ⟶ coneCover a h from deck a h s).hom.continuous⟩
  exact IsCoveringMap.of_mulAction (G := Q) (isQuotientMap_proj a h) (proj_eq_iff a h)
    (exists_isOpen a h)

end coneCover

end TopCat

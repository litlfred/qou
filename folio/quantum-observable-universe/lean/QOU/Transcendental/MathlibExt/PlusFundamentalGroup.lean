import MathlibExt.HigherKGroup
import MathlibExt.NerveProduct
import QOU.Transcendental.MathlibExt.CoveringDeck
import QOU.Transcendental.MathlibExt.PlusCovering
import QOU.Transcendental.MathlibExt.SingularPi

/-!
# The fundamental group of the plus construction, and `K₁`

The fundamental group of `BP⁺` is `P ⧸ N`, for the largest perfect subgroup `N` of `P`
(`plusSpace.piOneEquiv`). For a ring `R` this gives `π₁(BGL(R)⁺) = GL(R) ⧸ E(R)`
(`KTheory.kOneEquiv`): Quillen's `K₁(R)` is the group `K₁(R)` of Bass.
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat

theorem segPoint_eq_of_zero {t : simplex.{u} 1} (h : t.down.1 0 = 0) : t = segPoint 0 := by
  rw [← segPoint_coordI t]
  exact congrArg segPoint (Subtype.ext (congrArg NNReal.toReal h))

theorem segPoint_eq_of_one {t : simplex.{u} 1} (h : t.down.1 1 = 0) : t = segPoint 1 := by
  have e := coord_one_dim t
  have h1 : (t.down.1 1 : ℝ) = 0 := congrArg NNReal.toReal h
  rw [h1, add_zero] at e
  rw [← segPoint_coordI t]
  exact congrArg segPoint (Subtype.ext e)

end TopCat

namespace SSet

open TopCat

variable {K L : SSet.{u}}

theorem vertex_eq_pointOf (v : K _⦋0⦌) (t : simplex.{u} 0) : vertex K v = pointOf v t :=
  congrArg (charMap v) (Subsingleton.elim (α := simplex.{u} 0) _ _)

/-- The path in the realization given by a simplex of dimension one, from its last vertex to its first. -/
noncomputable def edgePath (x : K _⦋1⦌) {a b : K _⦋0⦌} (ha : K.δ 0 x = a) (hb : K.δ 1 x = b) :
    Path (vertex K a) (vertex K b) where
  toFun s := pointOf x (segPoint s)
  continuous_toFun := (charMap x).hom.continuous.comp continuous_segPoint
  source' := by
    subst ha
    refine Eq.trans ?_ (vertex_eq_pointOf _ (vertices 0 0)).symm
    refine Eq.trans ?_ (pointOf_map (SimplexCategory.δ 0) x (vertices 0 0)).symm
    exact congrArg (pointOf x) (segPoint_eq_of_zero (push_δ_self (0 : Fin 2) _)).symm
  target' := by
    subst hb
    refine Eq.trans ?_ (vertex_eq_pointOf _ (vertices 0 0)).symm
    refine Eq.trans ?_ (pointOf_map (SimplexCategory.δ 1) x (vertices 0 0)).symm
    exact congrArg (pointOf x) (segPoint_eq_of_one (push_δ_self (1 : Fin 2) _)).symm

theorem map_edgePath (f : K ⟶ L) (x : K _⦋1⦌) {a b : K _⦋0⦌} (ha : K.δ 0 x = a) (hb : K.δ 1 x = b)
    (s : unitInterval) : toTop.map f (edgePath x ha hb s) = pointOf (f.app _ x) (segPoint s) :=
  toTop_map_pointOf f x _

end SSet

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The action of `Q` on the covering. -/
@[reducible] noncomputable def deckAction : MulAction Q (coneCover a h) where
  smul s := act (deck a h s)
  one_smul x := by
    change act (deck a h 1) x = x
    rw [map_one]; rfl
  mul_smul s t x := by
    change act (deck a h (s * t)) x = _
    rw [map_mul]; rfl

/-- The base point of the covering. -/
noncomputable def basePt : coneCover a h :=
  (toTop.map (nerveCover.ofKer π) ≫ incl a h) (classifyingSpace.pt π.ker)

theorem proj_basePt : proj a h (basePt a h) = mappingCone.incl (classifyingSpace.map a)
    (classifyingSpace.pt P) := by
  have e₁ : incl a h ≫ proj a h =
      toTop.map (nerveCover.proj π) ≫ mappingCone.incl (classifyingSpace.map a) :=
    doubleCylinder.incl_map ..
  have e₂ : toTop.map (nerveCover.ofKer π) ≫ toTop.map (nerveCover.proj π) =
      classifyingSpace.map π.ker.subtype := (toTop.map_comp _ _).symm
  have e₃ : (toTop.map (nerveCover.ofKer π) ≫ incl a h) ≫ proj a h =
      classifyingSpace.map π.ker.subtype ≫ mappingCone.incl (classifyingSpace.map a) := by
    rw [Category.assoc, e₁, reassoc_of% e₂]
  exact (ConcreteCategory.congr_hom e₃ (classifyingSpace.pt π.ker)).trans
    (congrArg (mappingCone.incl (classifyingSpace.map a)) (classifyingSpace.map_pt _))

/-! ### The loop of an element of `P` -/

/-- The simplex of the nerve given by an element. -/
noncomputable def edgeOf {G : Type u} [Group G] (g : G) : (nerve (SingleObj G)) _⦋1⦌ :=
  (groupHomology.barEquiv G 1).symm fun _ => g

theorem nerveArrow_edgeOf (g : P) : nerveArrow (edgeOf g) (Fin.zero_le (1 : Fin 2)) = g⁻¹ := by
  have h := congrFun ((groupHomology.barEquiv P 1).apply_symm_apply fun _ => g) 0
  exact (inv_inv _).symm.trans (congrArg (·⁻¹) h)

/-- The simplex of the covering over an element `g`, with the labels `π g` and `1`. -/
noncomputable def liftEdge (g : P) : (nerveCover π) _⦋1⦌ :=
  ⟨⟨edgeOf g, fun i => π (nerveArrow (edgeOf g) (Fin.zero_le i)) * π g⟩, fun i j h => by
    refine Eq.trans ?_ (mul_assoc _ _ _)
    refine congrArg (· * π g) (Eq.trans ?_ (map_mul π _ _))
    exact congrArg π (nerveArrow_trans (edgeOf g) (Fin.zero_le i) h)⟩

variable (π) in
/-- The base vertex of the covering. -/
noncomputable def baseVertex : (nerveCover π) _⦋0⦌ :=
  (nerveCover.ofKer π).app _ ((nerveEquiv (SingleObj π.ker)).symm (SingleObj.star π.ker))

theorem basePt_eq : basePt a h = incl a h (vertex _ (baseVertex π)) :=
  congrArg (incl a h) (map_vertex (nerveCover.ofKer π) _)

theorem vertex_ext {x y : (nerveCover π) _⦋0⦌} (e : x.1.2 0 = y.1.2 0) : x = y :=
  Subtype.ext (Prod.ext (Subsingleton.elim (α := (groupHomology.N P) _⦋0⦌) _ _)
    (funext fun i => by
      obtain rfl : i = 0 := Fin.ext (Nat.lt_one_iff.1 i.2)
      exact e))

theorem liftEdge_zero (g : P) : (nerveCover π).δ 0 (liftEdge g) = baseVertex π := vertex_ext <| by
  change π (nerveArrow (edgeOf g) (Fin.zero_le (1 : Fin 2))) * π g = 1
  rw [nerveArrow_edgeOf, map_inv, inv_mul_cancel]

theorem liftEdge_one (g : P) : (nerveCover π).δ 1 (liftEdge g) =
    (nerveCover.deck π (π g)⁻¹).app _ (baseVertex π) := vertex_ext <| by
  change π (nerveArrow (edgeOf g) (Fin.zero_le (0 : Fin 2))) * π g = 1 * (π g)⁻¹⁻¹
  have e : nerveArrow (edgeOf g) (Fin.zero_le (0 : Fin 2)) = 1 := (edgeOf g).map_id 0
  rw [e, map_one, inv_inv]

theorem act_deck_incl (s : Q) (y : toTop.obj (nerveCover π)) :
    act (deck a h s) (incl a h y) = incl a h (toTop.map (nerveCover.deck π s) y) :=
  doubleCylinder.map_incl_apply _ _ _ (deck_left a h s) (deck_right s) y

theorem proj_incl (y : toTop.obj (nerveCover π)) : proj a h (incl a h y) =
    mappingCone.incl (classifyingSpace.map a) (toTop.map (nerveCover.proj π) y) :=
  ConcreteCategory.congr_hom (doubleCylinder.incl_map _ _ _ _ _) y

/-- The path in the covering from the base point to its translate by `(π g)⁻¹`. -/
noncomputable def liftPath (g : P) :
    letI := deckAction a h
    Path (basePt a h) ((π g)⁻¹ • basePt a h) :=
  letI := deckAction a h
  ((edgePath (liftEdge g) (liftEdge_zero g) (liftEdge_one g)).map (incl a h).hom.continuous).cast
    (basePt_eq a h) <| by
      change act (deck a h (π g)⁻¹) (basePt a h) = _
      rw [basePt_eq, act_deck_incl, map_vertex]

theorem proj_liftPath (g : P) (s : unitInterval) : proj a h (liftPath a h g s) =
    mappingCone.incl (classifyingSpace.map a) (pointOf (edgeOf g) (segPoint s)) :=
  (proj_incl a h _).trans (congrArg _ (toTop_map_pointOf _ _ _))

/-- **The fundamental group of the mapping cone**, if the covering is simply connected. -/
noncomputable def piOneEquiv [SimplyConnectedSpace (coneCover a h)] :
    Q ≃* KanPi (singVertex (proj a h (basePt a h))) 0 :=
  letI := deckAction a h
  haveI : ContinuousConstSMul Q (coneCover a h) :=
    ⟨fun s => (show coneCover a h ⟶ coneCover a h from deck a h s).hom.continuous⟩
  deckEquiv (p := proj a h) (proj_eq_iff a h) (basePt a h) (isCoveringMap_proj a h) fun s x hs => by
    obtain ⟨U, -, hx, H⟩ := exists_isOpen a h x
    by_contra hne
    exact H s hne x hx ((congrArg (· ∈ U) hs).mpr hx)

theorem piOneEquiv_apply [SimplyConnectedSpace (coneCover a h)] (g : P) :
    letI := deckAction a h
    piOneEquiv a h (π g) =
      KanPi.mk (arc (orbitLoop (proj a h) (proj_eq_iff a h) (basePt a h) (liftPath a h g))) :=
  letI := deckAction a h
  orbitClass_eq (proj a h) (proj_eq_iff a h) (basePt a h) (liftPath a h g)

end TopCat.coneCover

namespace plusSpace

open TopCat

/-- **The fundamental group of `BP⁺`** is the quotient of `P` by its largest perfect subgroup. -/
noncomputable def piOneEquiv (P : Type u) [Group P] :
    HomotopyGroup.Pi 1 (plusSpace P) (pt P) ≃* P ⧸ (AcyclicCover.proj P).range :=
  (piIso 0 (plusSpace P) (pt P)).trans <|
    (kanIso (Iso.refl (plusSpace P)) (coneCover.proj_basePt _ (AcyclicCover.mk_proj P)) 0).symm.trans
      (coneCover.piOneEquiv (AcyclicCover.proj P) (AcyclicCover.mk_proj P)).symm

/-- The loop in `BP⁺` of an element of `P`. -/
noncomputable def loopOf {P : Type u} [Group P] (g : P) : Path (pt P) (pt P) :=
  ((edgePath (coneCover.edgeOf g) rfl rfl).map (incl P).hom.continuous).cast
    (congrArg (fun v => incl P (vertex _ v)) (Subsingleton.elim (α := (groupHomology.N P) _⦋0⦌) _ _))
    (congrArg (fun v => incl P (vertex _ v)) (Subsingleton.elim (α := (groupHomology.N P) _⦋0⦌) _ _))

/-- The class in the fundamental group of `BP⁺` of an element of `P`. -/
noncomputable def classOf {P : Type u} [Group P] (g : P) : HomotopyGroup.Pi 1 (plusSpace P) (pt P) :=
  (piIso 0 (plusSpace P) (pt P)).symm (KanPi.mk (arc (loopOf g)))

/-- The isomorphism takes the class of `g` to the coset of `g`. -/
theorem piOneEquiv_classOf {P : Type u} [Group P] (g : P) : piOneEquiv P (classOf g) = g := by
  refine (coneCover.piOneEquiv (AcyclicCover.proj P) (AcyclicCover.mk_proj P)).symm_apply_eq.2 ?_
  refine (kanIso (Iso.refl (plusSpace P))
    (coneCover.proj_basePt _ (AcyclicCover.mk_proj P)) 0).symm_apply_eq.2 ?_
  refine ((piIso 0 (plusSpace P) (pt P)).apply_symm_apply _).trans ?_
  refine Eq.trans ?_ (congrArg _ (coneCover.piOneEquiv_apply (AcyclicCover.proj P)
    (AcyclicCover.mk_proj P) g).symm)
  refine Eq.trans ?_ (kanMap_mk _ _ _).symm
  refine congrArg KanPi.mk (Subtype.ext (sing_ext fun t => ?_))
  exact (coneCover.proj_liftPath (AcyclicCover.proj P) (AcyclicCover.mk_proj P) g _).symm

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

theorem classOf_surjective {P : Type u} [Group P] : Function.Surjective (classOf (P := P)) := fun a => by
  obtain ⟨g, hg⟩ := QuotientGroup.mk_surjective (piOneEquiv P a)
  exact ⟨g, (piOneEquiv P).injective ((piOneEquiv_classOf g).trans hg)⟩

end plusSpace

namespace KTheory

/-- **Quillen's `K₁(R) = π₁(BGL(R)⁺)` is `GL(R) ⧸ E(R)`**, for every ring `R`. -/
noncomputable def kOneEquiv (R : Type u) [Ring R] : KGroupSucc R 0 ≃* KOne R :=
  (plusSpace.piOneEquiv (stableGL R)).trans
    (QuotientGroup.quotientMulEquivOfEq (range_proj_stableGL R))

theorem kOneEquiv_classOf {R : Type u} [Ring R] (g : stableGL R) :
    kOneEquiv R (plusSpace.classOf g) = kOneMk g :=
  congrArg (QuotientGroup.quotientMulEquivOfEq (range_proj_stableGL R)) (plusSpace.piOneEquiv_classOf g)

/-- **The isomorphism `K₁(R) = GL(R) ⧸ E(R)` is natural in `R`.** -/
theorem kOneEquiv_naturality {R S : Type u} [Ring R] [Ring S] (f : R →+* S) (a : KGroupSucc R 0) :
    kOneEquiv S (kGroupSuccMap f 0 a) = kOneMap f (kOneEquiv R a) := by
  obtain ⟨g, rfl⟩ := plusSpace.classOf_surjective a
  rw [kOneEquiv_classOf]
  exact (congrArg (kOneEquiv S) (plusSpace.map_classOf (mapStableGL f) g)).trans (kOneEquiv_classOf _)

end KTheory

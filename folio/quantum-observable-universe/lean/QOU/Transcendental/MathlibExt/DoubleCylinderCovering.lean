import QOU.Transcendental.MathlibExt.CoveringAction
import QOU.Transcendental.MathlibExt.DoubleCylinderHomology

/-!
# Coverings of double mapping cylinders

Let a group `G` act on `X`, `Y` and `V`, let `f : X ⟶ Y` and `g : X ⟶ V` be equivariant, and let
`a : X ⟶ X'`, `b : Y ⟶ Y'` and `c : V ⟶ V'` be quotients by these actions.

* `TopCat.doubleCylinder.deck`: the action of `G` on the double mapping cylinder of `f` and `g`.
* `TopCat.doubleCylinder.map_eq_iff`, `TopCat.doubleCylinder.isQuotientMap_map`: the double mapping
  cylinder of the quotients is the quotient of the double mapping cylinder.
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

/-- An endomorphism of a space, as a function. -/
abbrev TopCat.act {X : TopCat.{u}} (e : End X) (x : X) : X := (show X ⟶ X from e) x

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

section

variable (a : X ⟶ X') (b : Y ⟶ Y') (c : V ⟶ V') (h : a ≫ f' = f ≫ b) (h' : a ≫ g' = g ≫ c)

theorem cyl_map : cyl f g ≫ map a b c h h' = cylinderMap a ≫ cyl f' g' := by
  simp [cyl, map]

theorem inr_map : inr f g ≫ map a b c h h' = c ≫ inr f' g' := by
  simp [inr, map]

theorem map_cyl_apply (x : X) (t : I) : map a b c h h' (cyl f g (x, t)) = cyl f' g' (a x, t) :=
  ConcreteCategory.congr_hom (cyl_map a b c h h') (x, t)

theorem map_incl_apply (y : Y) : map a b c h h' (incl f g y) = incl f' g' (b y) :=
  ConcreteCategory.congr_hom (incl_map a b c h h') y

theorem map_inr_apply (v : V) : map a b c h h' (inr f g v) = inr f' g' (c v) :=
  ConcreteCategory.congr_hom (inr_map a b c h h') v

end

/-- Every point lies in the interior of the cylinder or in one of the ends. -/
theorem exists_point' (p : doubleCylinder f g) :
    (∃ (x : X) (t : I), t ≠ 0 ∧ t ≠ 1 ∧ cyl f g (x, t) = p) ∨ (∃ y, incl f g y = p) ∨
      ∃ v, inr f g v = p := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | h | h
  · by_cases h₀ : t = 0
    · subst h₀; exact Or.inr (Or.inl ⟨_, (cyl_zero_apply f g x).symm⟩)
    by_cases h₁ : t = 1
    · subst h₁; exact Or.inr (Or.inr ⟨_, (cyl_one_apply f g x).symm⟩)
    exact Or.inl ⟨x, t, h₀, h₁, rfl⟩
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

variable {G : Type v} [Group G] (ρX : G →* End X) (ρY : G →* End Y) (ρV : G →* End V)
  (hf : ∀ s, ρX s ≫ f = f ≫ ρY s) (hg : ∀ s, ρX s ≫ g = g ≫ ρV s)

/-- The action of `G` on the double mapping cylinder. -/
noncomputable def deck : G →* End (doubleCylinder f g) where
  toFun s := map (ρX s) (ρY s) (ρV s) (hf s) (hg s)
  map_one' := by
    refine Eq.trans ?_ (map_id f g)
    congr 1
    exacts [ρX.map_one, ρY.map_one, ρV.map_one]
  map_mul' s t := by
    refine Eq.trans ?_ (map_comp (ρX t) (ρY t) (ρV t) (hf t) (hg t) (ρX s) (ρY s) (ρV s) (hf s) (hg s))
    congr 1
    exacts [ρX.map_mul s t, ρY.map_mul s t, ρV.map_mul s t]

variable {ρX ρY ρV} {a : X ⟶ X'} {b : Y ⟶ Y'} {c : V ⟶ V'} (h : a ≫ f' = f ≫ b)
  (h' : a ≫ g' = g ≫ c)

/-- The fibres of the map of double mapping cylinders are the orbits. -/
theorem map_eq_iff (oX : ∀ x y, a x = a y ↔ ∃ s, act (ρX s) x = y)
    (oY : ∀ x y, b x = b y ↔ ∃ s, act (ρY s) x = y) (oV : ∀ x y, c x = c y ↔ ∃ s, act (ρV s) x = y)
    (p q : doubleCylinder f g) :
    map a b c h h' p = map a b c h h' q ↔ ∃ s, act (deck ρX ρY ρV hf hg s) p = q := by
  constructor
  · intro e
    rcases exists_point' p with ⟨x, t, h₀, h₁, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩ <;>
      rcases exists_point' q with ⟨x', t', h₀', h₁', rfl⟩ | ⟨y', rfl⟩ | ⟨v', rfl⟩ <;>
      simp only [map_cyl_apply, map_incl_apply, map_inr_apply] at e
    · have e' := cyl_injOn f' g' (z := (a x', t')) (z' := (a x, t)) h₀' h₁' e
      obtain ⟨s, hs⟩ := (oX _ _).mp (congrArg Prod.fst e')
      obtain rfl : t = t' := congrArg Prod.snd e'
      exact ⟨s, (map_cyl_apply _ _ _ (hf s) (hg s) x t).trans
        (congrArg (fun z => cyl f g (z, t)) hs)⟩
    · exact absurd (cyl_eq_incl f' g' e).1 h₀
    · exact absurd (cyl_eq_inr f' g' e).1 h₁
    · exact absurd (cyl_eq_incl f' g' e.symm).1 h₀'
    · obtain ⟨s, hs⟩ := (oY _ _).mp (incl_injective f' g' e)
      exact ⟨s, (map_incl_apply _ _ _ (hf s) (hg s) y).trans (congrArg (incl f g) hs)⟩
    · exact absurd e (incl_ne_inr f' g' _ _)
    · exact absurd (cyl_eq_inr f' g' e.symm).1 h₁'
    · exact absurd e.symm (incl_ne_inr f' g' _ _)
    · obtain ⟨s, hs⟩ := (oV _ _).mp (inr_injective f' g' e)
      exact ⟨s, (map_inr_apply _ _ _ (hf s) (hg s) v).trans (congrArg (inr f g) hs)⟩
  · rintro ⟨s, rfl⟩
    rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
    · refine Eq.trans ?_ (congrArg (map a b c h h') (map_cyl_apply _ _ _ (hf s) (hg s) x t)).symm
      rw [map_cyl_apply, map_cyl_apply, (oX x _).mpr ⟨s, rfl⟩]
    · refine Eq.trans ?_ (congrArg (map a b c h h') (map_incl_apply _ _ _ (hf s) (hg s) y)).symm
      rw [map_incl_apply, map_incl_apply, (oY y _).mpr ⟨s, rfl⟩]
    · refine Eq.trans ?_ (congrArg (map a b c h h') (map_inr_apply _ _ _ (hf s) (hg s) v)).symm
      rw [map_inr_apply, map_inr_apply, (oV v _).mpr ⟨s, rfl⟩]

/-- A set is open if its preimage under the map of double mapping cylinders is open. -/
theorem isOpen_of_preimage_map (sa : Function.Surjective a) (qa : IsOpenMap a) (qb : IsQuotientMap b)
    (qc : IsQuotientMap c) {U : Set (doubleCylinder f' g')} (hU : IsOpen (map a b c h h' ⁻¹' U)) :
    IsOpen U := by
  rw [isOpen_iff] at hU ⊢
  obtain ⟨h₁, h₂, h₃⟩ := hU
  refine ⟨?_, ?_, ?_⟩
  · have q : IsQuotientMap (Prod.map a id : X × I → X' × I) :=
      (qa.prodMap IsOpenMap.id).isQuotientMap (a.hom.continuous.prodMap continuous_id)
        (sa.prodMap Function.surjective_id)
    refine q.isOpen_preimage.mp ?_
    convert h₁ using 1
    ext ⟨x, t⟩
    exact iff_of_eq (congrArg (· ∈ U) (map_cyl_apply a b c h h' x t).symm)
  · refine qb.isOpen_preimage.mp ?_
    convert h₂ using 1
    ext y
    exact iff_of_eq (congrArg (· ∈ U) (map_incl_apply a b c h h' y).symm)
  · refine qc.isOpen_preimage.mp ?_
    convert h₃ using 1
    ext v
    exact iff_of_eq (congrArg (· ∈ U) (map_inr_apply a b c h h' v).symm)

/-- The map of double mapping cylinders of quotient maps is a quotient map. -/
theorem isQuotientMap_map (sa : Function.Surjective a) (qa : IsOpenMap a) (qb : IsQuotientMap b)
    (qc : IsQuotientMap c) : IsQuotientMap (map a b c h h') := by
  refine isQuotientMap_iff.mpr ⟨fun p => ?_, fun U =>
    ⟨fun hU => hU.preimage (map a b c h h').hom.continuous,
      isOpen_of_preimage_map h h' sa qa qb qc⟩⟩
  rcases exists_point f' g' p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · obtain ⟨x, rfl⟩ := sa x; exact ⟨_, map_cyl_apply ..⟩
  · obtain ⟨y, rfl⟩ := qb.surjective y; exact ⟨_, map_incl_apply ..⟩
  · obtain ⟨v, rfl⟩ := qc.surjective v; exact ⟨_, map_inr_apply ..⟩

end TopCat.doubleCylinder

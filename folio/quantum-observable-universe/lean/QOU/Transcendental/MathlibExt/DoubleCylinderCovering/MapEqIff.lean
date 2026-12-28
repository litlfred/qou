import QOU.Transcendental.MathlibExt.DoubleCylinderCovering.ExistsPointPrime

/-!
# DoubleCylinderCovering: `map_eq_iff`

* `deck`: the action of `G` on the double mapping cylinder.
* `map_eq_iff`: the fibres of the map of double mapping cylinders are the orbits.

Archimedean step: T3 `map_eq_iff`
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

variable {G : Type v} [Group G] (ρX : G →* End X) (ρY : G →* End Y) (ρV : G →* End V)
  (hf : ∀ s, (ρX s).asHom ≫ f = f ≫ (ρY s).asHom) (hg : ∀ s, (ρX s).asHom ≫ g = g ≫ (ρV s).asHom)

/-- The map of double mapping cylinders depends only on its three components. -/
theorem map_congr {a a' : X ⟶ X'} {b b' : Y ⟶ Y'} {c c' : V ⟶ V'} (ha : a = a') (hb : b = b')
    (hc : c = c') {h : a ≫ f' = f ≫ b} {h' : a ≫ g' = g ≫ c} {k : a' ≫ f' = f ≫ b'}
    {k' : a' ≫ g' = g ≫ c'} : map a b c h h' = map a' b' c' k k' := by
  subst ha hb hc
  rfl

/-- The action of `G` on the double mapping cylinder. -/
noncomputable def deck : G →* End (doubleCylinder f g) where
  toFun s := .of (map (ρX s).asHom (ρY s).asHom (ρV s).asHom (hf s) (hg s))
  map_one' := End.ext <| (map_congr (h := hf 1) (h' := hg 1) (congrArg End.asHom ρX.map_one)
    (congrArg End.asHom ρY.map_one) (congrArg End.asHom ρV.map_one)).trans (map_id f g)
  map_mul' s t := End.ext <| (map_congr (h := hf (s * t)) (h' := hg (s * t))
    (congrArg End.asHom (ρX.map_mul s t))
    (congrArg End.asHom (ρY.map_mul s t)) (congrArg End.asHom (ρV.map_mul s t))).trans
      (map_comp (ρX t).asHom (ρY t).asHom (ρV t).asHom (hf t) (hg t)
        (ρX s).asHom (ρY s).asHom (ρV s).asHom (hf s) (hg s))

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

end TopCat.doubleCylinder

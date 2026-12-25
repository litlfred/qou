import QOU.MathlibExt.DoubleCylinderHomology.HalfMem

/-!
# DoubleCylinderHomology: `quasiIso_toMiddle`

* `toMiddle`: `X` in the intersection, at height `1 / 2`.
* `quasiIso_toMiddle`

Archimedean step: T3 `quasiIso_toMiddle`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable (k : Type u) [Ring k]

/-- `X` in the intersection, at height `1 / 2`. -/
noncomputable def toMiddle : X ⟶ of (lower f g ∩ upper f g : Set (doubleCylinder f g)) :=
  ofHom ⟨fun x => ⟨cyl f g (x, half), half_mem f g x⟩,
    ((cyl f g).hom.continuous.comp (by fun_prop : Continuous fun x : X => (x, half))).subtype_mk _⟩

theorem quasiIso_toMiddle : QuasiIso ((chains k).map (toMiddle f g)) := by
  let H := slideAt f g mid mid_zero_right mid_one_right
  have cH := continuous_slide f g mid mid_zero_right mid_one_right
  have ex (p : (lower f g ∩ upper f g : Set (doubleCylinder f g))) : ∃ z : X × I, cyl f g z = p := by
    obtain ⟨p, h, h'⟩ := p
    rcases exists_point f g p with hz | ⟨y, rfl⟩ | ⟨v, rfl⟩
    · exact hz
    · change (1 / 3 : ℝ) < height f g (incl f g y) at h'
      rw [height_incl] at h'; norm_num at h'
    · change (height f g (inr f g v) : ℝ) < 2 / 3 at h
      rw [height_inr] at h; norm_num at h
  choose c hc using ex
  have hl (p) : ((c p).2 : ℝ) < 2 / 3 := by
    have := p.2.1
    rw [← hc p] at this
    change (height f g (cyl f g (c p)) : ℝ) < 2 / 3 at this
    rwa [height_cyl] at this
  have hu (p) : 1 / 3 < ((c p).2 : ℝ) := by
    have := p.2.2
    rw [← hc p] at this
    change (1 / 3 : ℝ) < height f g (cyl f g (c p)) at this
    rwa [height_cyl] at this
  let J : Set (X × I) := {z | 1 / 3 < (z.2 : ℝ) ∧ (z.2 : ℝ) < 2 / 3}
  have cJ : Continuous fun z : X × I => (z.2 : ℝ) := continuous_subtype_val.comp continuous_snd
  have hJ : IsOpen J := (isOpen_lt continuous_const cJ).inter (isOpen_lt cJ continuous_const)
  have ne (z) (hz : z ∈ J) : z.2 ≠ 0 ∧ z.2 ≠ 1 := by
    constructor
    · intro h; have := hz.1; rw [h] at this; norm_num at this
    · intro h; have := hz.2; rw [h] at this; norm_num at this
  have gJ (p) : c p ∈ J := ⟨hu p, hl p⟩
  have cg : Continuous fun p => (c p).1 := by
    refine continuous_def.mpr fun O hO => ?_
    have : (fun p => (c p).1) ⁻¹' O =
        Subtype.val ⁻¹' (cyl f g '' ((fun z : X × I => z.1) ⁻¹' O ∩ J)) := by
      ext p
      constructor
      · exact fun hp => ⟨c p, ⟨hp, gJ p⟩, hc p⟩
      · rintro ⟨z, ⟨hz, hz'⟩, e⟩
        obtain rfl := cyl_injOn f g (ne z hz').1 (ne z hz').2 ((hc p).trans e.symm)
        exact hz
    rw [this]
    exact (isOpen_image_cyl f g ((hO.preimage continuous_fst).inter hJ)
      fun z hz => ne z hz.2).preimage continuous_subtype_val
  let G : of (lower f g ∩ upper f g : Set (doubleCylinder f g)) ⟶ X := ofHom ⟨fun p => (c p).1, cg⟩
  have e : toMiddle f g ≫ G = 𝟙 X := TopCat.hom_ext (ContinuousMap.ext fun x =>
    (congrArg Prod.fst (cyl_injOn f g (ne _ (gJ (toMiddle f g x))).1 (ne _ (gJ _)).2
      (hc (toMiddle f g x)).symm)).symm)
  have hH (s : I) (p : (lower f g ∩ upper f g : Set (doubleCylinder f g))) :
      (height f g (H s p) : ℝ) = (1 - (s : ℝ)) * height f g p + s * (1 / 2) :=
    (congrArg Subtype.val (height_slide f g _ _ _ _ _)).trans (mid_coe s p.2.2 p.2.1)
  have hM (s : I) (p : (lower f g ∩ upper f g : Set (doubleCylinder f g))) :
      H s p ∈ lower f g ∩ upper f g := by
    have h₁ := s.2.1
    have h₂ := s.2.2
    have h₃ : (height f g p : ℝ) < 2 / 3 := p.2.1
    have h₄ : 1 / 3 < (height f g p : ℝ) := p.2.2
    constructor
    · change (height f g (H s p) : ℝ) < 2 / 3
      rw [hH]; nlinarith
    · change (1 / 3 : ℝ) < height f g (H s p)
      rw [hH]; nlinarith
  refine quasiIso_chains_of_homotopic (toMiddle f g) G (e ▸ ContinuousMap.Homotopic.refl _)
    (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun w => ⟨H w.1 w.2, hM w.1 w.2⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk fun w => hM w.1 w.2
      map_zero_left := fun p => Subtype.ext (slide_zero f g _ _ _ mid_zero_left p.1)
      map_one_left := fun p => Subtype.ext (by
        change H 1 p.1 = cyl f g ((c p).1, half)
        rw [← mid_one_left (hu p) (hl p), ← slide_cyl f g mid mid_zero_right mid_one_right]
        exact congrArg (H 1) (hc p).symm) }⟩)

end TopCat.doubleCylinder

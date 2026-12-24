import QOU.MathlibExt.DoubleCylinderHomology.LowerUnionUpper

/-!
# DoubleCylinderHomology: `quasiIso_toLower`

* `toLower`: `Y` in the lower part.
* `quasiIso_toLower`

Archimedean step: T3 `quasiIso_toLower`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable (k : Type u) [Ring k]

/-- `Y` in the lower part. -/
noncomputable def toLower : Y ⟶ of (lower f g) :=
  ofHom ⟨fun y => ⟨incl f g y, show (height f g (incl f g y) : ℝ) < 2 / 3 by
    rw [height_incl]; norm_num⟩, (incl f g).hom.continuous.subtype_mk _⟩

theorem quasiIso_toLower : QuasiIso ((chains k).map (toLower f g)) := by
  let H := slideAt f g down down_zero_right down_one_right
  have hr (p : lower f g) : H 1 p ∈ Set.range (incl f g) :=
    mem_range_incl ((height_slide f g _ _ _ _ _).trans (down_one_left p.2))
  choose r hr using hr
  have cH := continuous_slide f g down down_zero_right down_one_right
  let R : of (lower f g) ⟶ Y := ofHom ⟨r, (isClosedEmbedding_incl f g).isInducing.continuous_iff.mpr
    ((cH.comp (continuous_const.prodMk continuous_subtype_val)).congr fun p => (hr p).symm)⟩
  have e : toLower f g ≫ R = 𝟙 Y := TopCat.hom_ext (ContinuousMap.ext fun y =>
    incl_injective f g ((hr _).trans (slide_incl f g _ _ _ y 1)))
  refine quasiIso_chains_of_homotopic (toLower f g) R (e ▸ ContinuousMap.Homotopic.refl _)
    (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun w => ⟨H w.1 w.2, lt_of_le_of_lt (Subtype.coe_le_coe.mpr
        ((height_slide f g _ _ _ _ _).trans_le (down_le _ _))) w.2.2⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk _
      map_zero_left := fun p => Subtype.ext (slide_zero f g _ _ _ down_zero_left p.1)
      map_one_left := fun p => Subtype.ext (hr p).symm }⟩)

end TopCat.doubleCylinder

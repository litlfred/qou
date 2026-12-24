import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.QuasiIsoToLower

/-!
# DoubleCylinderHomology: `quasiIso_toUpper`

* `toUpper`: `V` in the upper part.
* `quasiIso_toUpper`

Archimedean step: T3 `quasiIso_toUpper`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable (k : Type u) [Ring k]

/-- `V` in the upper part. -/
noncomputable def toUpper : V ⟶ of (upper f g) :=
  ofHom ⟨fun v => ⟨inr f g v, show (1 / 3 : ℝ) < height f g (inr f g v) by
    rw [height_inr]; norm_num⟩, (inr f g).hom.continuous.subtype_mk _⟩

theorem quasiIso_toUpper : QuasiIso ((chains k).map (toUpper f g)) := by
  let H := slideAt f g up up_zero_right up_one_right
  have hr (p : upper f g) : H 1 p ∈ Set.range (inr f g) :=
    mem_range_inr ((height_slide f g _ _ _ _ _).trans (up_one_left p.2))
  choose r hr using hr
  have cH := continuous_slide f g up up_zero_right up_one_right
  let R : of (upper f g) ⟶ V := ofHom ⟨r, (isClosedEmbedding_inr f g).isInducing.continuous_iff.mpr
    ((cH.comp (continuous_const.prodMk continuous_subtype_val)).congr fun p => (hr p).symm)⟩
  have e : toUpper f g ≫ R = 𝟙 V := TopCat.hom_ext (ContinuousMap.ext fun v =>
    inr_injective f g ((hr _).trans (slide_inr f g _ _ _ v 1)))
  refine quasiIso_chains_of_homotopic (toUpper f g) R (e ▸ ContinuousMap.Homotopic.refl _)
    (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun w => ⟨H w.1 w.2, lt_of_lt_of_le w.2.2 (Subtype.coe_le_coe.mpr
        ((le_up _ _).trans_eq (height_slide f g _ _ _ _ _).symm))⟩
      continuous_toFun := (cH.comp (continuous_fst.prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk _
      map_zero_left := fun p => Subtype.ext (slide_zero f g _ _ _ up_zero_left p.1)
      map_one_left := fun p => Subtype.ext (hr p).symm }⟩)

end TopCat.doubleCylinder

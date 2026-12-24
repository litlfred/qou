import QOU.Core.TetFaceCorners
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.MemDevTile

/-!
# The developed space of an ideal gluing: `glued_of_devRel`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `glued_of_devRel`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Developed tetrahedra that are glued at a point are glued there in the gluing**: the two local
points are the same point of the space glued from the tetrahedra. -/
theorem glued_of_devRel {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions)
    {y : ↥(upperHalf : Set (Fin 3 → ℝ))} {j j' : TetIdx D.toGluing D.pair 0} (h : D.devRel y j j')
    (hj : y ∈ D.devTile j) (hj' : y ∈ D.devTile j') :
    (Quot.mk _ ⟨j.1.1, ⟨⟨poincareExt (j.1.2⁻¹ : SL2C) y.1, poincareExt_mapsTo (j.1.2⁻¹).2 y.2⟩,
      (mem_devTile_iff D j y).1 hj⟩⟩ : GluedTets D) =
      Quot.mk _ ⟨j'.1.1, ⟨⟨poincareExt (j'.1.2⁻¹ : SL2C) y.1, poincareExt_mapsTo (j'.1.2⁻¹).2 y.2⟩,
        (mem_devTile_iff D j' y).1 hj'⟩⟩ := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hfs : FaceStep D.toGluing D.pair D.stdForms D.g := fun i k p hp =>
    faceStep_of_conditions D hC i k hp
  let F : ∀ j, y ∈ D.devTile j → GluedTets D := fun j hj =>
    Quot.mk _ ⟨j.1.1, ⟨⟨poincareExt (j.1.2⁻¹ : SL2C) y.1, poincareExt_mapsTo (j.1.2⁻¹).2 y.2⟩,
      (mem_devTile_iff D j y).1 hj⟩⟩
  have key : ∀ j j', D.devRel y j j' → (y ∈ D.devTile j ↔ y ∈ D.devTile j') ∧
      ∀ (hj : y ∈ D.devTile j) (hj' : y ∈ D.devTile j'), F j hj = F j' hj' := by
    intro j j' h
    induction h with
    | rel a b h =>
      obtain ⟨h1, h2, k, rfl⟩ := h
      refine ⟨⟨fun _ => h2, fun _ => h1⟩, fun hj hj' => Quot.sound ⟨k, ?_, rfl, ?_⟩⟩
      · have h3 : (pullSL (D.stdForms a.1.1 k) (1 * a.1.2 * D.g a.1.1)⁻¹).eval (emb y.1) = 0 :=
          le_antisymm (not_lt.1 fun h0 => not_mem_tetCross hwf hpp hβ hfs 1 a k h0 h2) (h1.2 k)
        have h4 := sign_pullSL_mul _ (hβ a.1.1 k) a.1.2 (D.g a.1.1) y.2
        rw [one_mul] at h3
        have h5 := (QOU.Core.TetFaceCorners.eq_zero_iff_of_sign h4.1 h4.2).1 h3
        simpa only [faceVal, one_mul] using h5
      · change poincareExt ((a.1.2 * (D.pair a.1.1 k)⁻¹)⁻¹ : SL2C) y.1 =
          poincareExt _ (poincareExt _ y.1)
        rw [mul_inv_rev, inv_inv]
        exact poincareExt_mul_SL _ _ y.2
    | refl a => exact ⟨Iff.rfl, fun _ _ => rfl⟩
    | symm a b _ ih => exact ⟨ih.1.symm, fun hj hj' => (ih.2 hj' hj).symm⟩
    | trans a b c _ _ ih₁ ih₂ =>
      exact ⟨ih₁.1.trans ih₂.1, fun hj hj' =>
        (ih₁.2 hj (ih₁.1.1 hj)).trans (ih₂.2 (ih₁.1.1 hj) hj')⟩
  exact (key j j' h).2 hj hj'

end QOU.Archimedean.IdealPoincareGlobalStep

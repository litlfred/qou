import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevSmul
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.GluedOfDevRel
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.MemDevTileMul

/-!
# The developed space of an ideal gluing: definitions

The developed space, its developing map to `ℍ³`, its projection to the glued space, and the action of
the closed walks. The overview is in `QOU.Transcendental.MassTheory.IdealGluingDeveloped`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

variable {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)

/-- **The developed space**: the tetrahedra developed along the walks from the tetrahedron `0`, glued
along the faces they cross. -/
def DevSpace : Type := Developed D.devTile D.devRel

instance : TopologicalSpace (DevSpace D) :=
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  inferInstanceAs (TopologicalSpace (Developed D.devTile D.devRel))

variable {D} in
/-- The point `y` of the developed tetrahedron `j`. -/
def devPt (j : TetIdx D.toGluing D.pair 0) (y : ↥(upperHalf : Set (Fin 3 → ℝ)))
    (h : y ∈ D.devTile j) : DevSpace D := Quotient.mk (devSetoid D.devTile D.devRel) ⟨(j, y), h⟩

/-- **The developing map**, from the developed space to `ℍ³`. -/
def dev : DevSpace D → ↥(upperHalf : Set (Fin 3 → ℝ)) := devMap D.devTile D.devRel

variable {D}

/-- **The projection** from the developed space to the space glued from the tetrahedra. -/
noncomputable def devProj (hC : D.EdgeConditions) : DevSpace D → GluedTets D :=
  Quotient.lift (fun a : TilePt D.devTile => Quot.mk _
    ⟨a.1.1.1.1, ⟨⟨poincareExt (a.1.1.1.2⁻¹ : SL2C) a.1.2.1, poincareExt_mapsTo (a.1.1.1.2⁻¹).2 a.1.2.2⟩,
      (mem_devTile_iff D a.1.1 a.1.2).1 a.2⟩⟩) (by
    intro a b h
    induction h with
    | rel a b h =>
      obtain ⟨⟨j, y⟩, hj⟩ := a
      obtain ⟨⟨j', y'⟩, hj'⟩ := b
      obtain ⟨h1, h2⟩ := h
      obtain rfl : y = y' := h1
      exact glued_of_devRel D hC h2 hj hj'
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂)

/-- **The action of a closed walk** on the developed space. -/
noncomputable def devAct (hC : D.EdgeConditions) {γ : SL2C} (hγ : Reach D.toGluing D.pair 0 0 γ) :
    DevSpace D → DevSpace D :=
  Quotient.lift (fun a : TilePt D.devTile => devPt (holSMul hγ a.1.1)
    ⟨poincareExt (γ : SL2C) a.1.2.1, poincareExt_mapsTo γ.2 a.1.2.2⟩
      ((devTile_devRel_smul D hC hγ a.1.2 a.1.1 a.1.1).1.2 a.2)) (by
    intro a b h
    induction h with
    | rel a b h =>
      obtain ⟨⟨j, y⟩, hj⟩ := a
      obtain ⟨⟨j', y'⟩, hj'⟩ := b
      obtain ⟨h1, h2⟩ := h
      obtain rfl : y = y' := h1
      exact Quotient.sound (Relation.EqvGen.rel _ _
        ⟨rfl, (devTile_devRel_smul D hC hγ y j j').2.2 h2⟩)
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂)

/-- The action of `SL(2, ℂ)` on `ℍ³`. -/
noncomputable def slAct (g : SL2C) (y : ↥(upperHalf : Set (Fin 3 → ℝ))) : ↥(upperHalf : Set (Fin 3 → ℝ)) :=
  ⟨poincareExt (g : SL2C) y.1, poincareExt_mapsTo g.2 y.2⟩

/-- The tetrahedron `i`, developed along a walk with holonomy `h`. -/
noncomputable def devSec {i : Fin n} {h : SL2C} (hr : Reach D.toGluing D.pair 0 i h)
    (p : ClosedTet D i) : DevSpace D :=
  devPt ⟨(i, h), hr⟩ (slAct h p.1) (mem_devTile_of_closedTet D hr p)

end QOU.Archimedean.IdealPoincareGlobalStep

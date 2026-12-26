import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTets

/-!
# The developed space of an ideal gluing: `devTile_devRel_smul`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `devTile_devRel_smul`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Closed walks move the developed tetrahedra and their gluings.** -/
theorem devTile_devRel_smul {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions)
    {γ : SL2C} (hγ : Reach D.toGluing D.pair 0 0 γ) (y : ↥(upperHalf : Set (Fin 3 → ℝ)))
    (j k : TetIdx D.toGluing D.pair 0) :
    ((⟨poincareExt (γ : SL2C) y.1, poincareExt_mapsTo γ.2 y.2⟩ : ↥(upperHalf : Set (Fin 3 → ℝ))) ∈
        D.devTile (holSMul hγ j) ↔ y ∈ D.devTile j) ∧
      (D.devRel ⟨poincareExt (γ : SL2C) y.1, poincareExt_mapsTo γ.2 y.2⟩ (holSMul hγ j)
        (holSMul hγ k) ↔ D.devRel y j k) := by
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  constructor
  · change poincareExt (γ : SL2C) y.1 ∈ tetTile D.stdForms D.g 1 (holSMul hγ j) ↔
      y.1 ∈ tetTile D.stdForms D.g 1 j
    rw [mem_tetTile_smul, one_mul, mem_tetTile_poincareExt hβ γ 1 j y.2, mul_one]
  · change tetRel D.stdForms D.g 1 (poincareExt (γ : SL2C) y.1) (holSMul hγ j) (holSMul hγ k) ↔
      tetRel D.stdForms D.g 1 y.1 j k
    rw [tetRel_smul hC.wellFormed hC.pair_partner hγ, one_mul, tetRel_poincareExt hβ γ 1 y.2,
      mul_one]

end QOU.Archimedean.IdealPoincareGlobalStep

import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTets

/-!
# The developed space of an ideal gluing: `mem_devTile_iff`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `mem_devTile_iff`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- A point lies in the developed tetrahedron `(i, h)` when `h⁻¹` moves it to the closed tetrahedron
`i` in its place. -/
theorem mem_devTile_iff {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (j : TetIdx D.toGluing D.pair 0)
    (y : ↥(upperHalf : Set (Fin 3 → ℝ))) : y ∈ D.devTile j ↔
      ∀ k, 0 ≤ faceVal D (poincareExt (j.1.2⁻¹ : SL2C) y.1) (j.1.1, 1) k := by
  have h1 : y ∈ D.devTile j ↔
      ∀ k, 0 ≤ (pullSL (D.stdForms j.1.1 k) (1 * j.1.2 * D.g j.1.1)⁻¹).eval (emb y.1) :=
    ⟨fun h => h.2, fun h => ⟨y.2, h⟩⟩
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  rw [h1]
  refine forall_congr' fun k => ?_
  rw [one_mul, nonneg_pullSL_mul _ (hβ _ k) j.1.2 (D.g j.1.1) y.2, faceVal,
    one_mul]

end QOU.Archimedean.IdealPoincareGlobalStep

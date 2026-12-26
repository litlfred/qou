import QOU.Transcendental.MassTheory.IdealGluingDeveloped.MemDevTile

/-!
# The developed space of an ideal gluing: `mem_devTile_of_closedTet`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `mem_devTile_of_closedTet`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- The walk holonomy `h` moves the closed tetrahedron `i` onto the developed tetrahedron `(i, h)`. -/
theorem mem_devTile_of_closedTet {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) {i : Fin n} {h : SL2C}
    (hr : Reach D.toGluing D.pair 0 i h) (p : ClosedTet D i) :
    (⟨poincareExt (h : SL2C) p.1.1, poincareExt_mapsTo h.2 p.1.2⟩ : ↥(upperHalf : Set (Fin 3 → ℝ))) ∈
      D.devTile ⟨(i, h), hr⟩ := by
  rw [mem_devTile_iff]
  simp only [poincareExt_inv_apply h p.1.2]
  exact p.2

end QOU.Archimedean.IdealPoincareGlobalStep

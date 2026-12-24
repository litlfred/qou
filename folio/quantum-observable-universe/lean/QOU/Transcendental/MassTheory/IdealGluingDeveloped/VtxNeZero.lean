import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedVertexData
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The vertex vectors of a placed gluing: `vtx_ne_zero`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `vtx_ne_zero`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- The vertex vectors of a placed gluing are not zero. -/
theorem vtx_ne_zero {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions)
    (c : Fin n × Fin 4) : D.vtx c ≠ 0 := fun h => by
  obtain ⟨l, hl⟩ : ∃ l, l ≠ c.2 := exists_ne c.2
  refine (D.placed_vertex_data hC).2.2 c.1 c.2 l hl.symm ?_
  rw [Prod.mk.eta, h]
  simp [QOU.Core.CuspLinkTriangle.vdet]

end QOU.Archimedean.IdealPoincareGlobalStep

import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SumTiles.FaceCross

/-!
# From the flags of a gluing to its tetrahedra: the dilogarithms: `defect_two`

Archimedean step: T3 defect_two
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex ExtendedBloch QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv TilePt

variable {n : ℕ} {G : Gluing n}

namespace TileLabels

variable (L : TileLabels G)

theorem defect_two (p : Fin n × Fin 4) : L.defect p + L.defect p = 0 := by
  unfold defect
  rw [← map_add, ← map_zero cls]
  refine cls_eq (∑ a ∈ Finset.univ.erase p.2, L.χ p.1 p.2 a) ?_
  ring

end TileLabels

end QOU.HyperbolicVolume.Neumann

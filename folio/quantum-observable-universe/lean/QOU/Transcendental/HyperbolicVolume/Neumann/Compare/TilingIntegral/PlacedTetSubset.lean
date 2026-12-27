import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileInt
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SumOverTiling

/-!
# The signed integrals over the tetrahedra of a tiling: `placedTet_subset`

Archimedean step: T3 placedTet_subset
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set

open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets

open QOU.Archimedean.ThurstonVolumeAdditivity QOU.Archimedean.IdealPoincare

open _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

theorem placedTet_subset (g : SL2C) (t : ℝ) (z : ℂ) : placedTet g t z ⊆ upperHalfSpace := by
  obtain ⟨g, rfl⟩ := exists_toSL2C g
  rintro _ ⟨q, hq, rfl⟩
  obtain ⟨y, rfl⟩ := exists_coordPt (normalTet_subset t z hq)
  rw [show poincareExt (toSL2C g).1 (coordPt y) = coordPt (smulH g y) from poincareExt_smulH g y]
  exact coordPt_mem _

end QOU.HyperbolicVolume.Neumann

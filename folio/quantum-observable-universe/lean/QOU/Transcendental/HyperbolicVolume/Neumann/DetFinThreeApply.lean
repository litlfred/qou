import QOU.Core.SlTwoEntries
import QOU.Core.SlTwoForm
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.BraidsAndKnots.NeumannFrames.DensityTri
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivComp

/-!
# The determinant of a linear map of `ℝ³` in coordinates

Archimedean step: T3 det_fin_three_apply
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The determinant of a linear map of `ℝ³` in coordinates. -/
theorem det_fin_three_apply (L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)) :
    L.det = L (Pi.single 0 1) 0 * L (Pi.single 1 1) 1 * L (Pi.single 2 1) 2 - L (Pi.single 0 1) 0 * L (Pi.single 2 1) 1 *
      L (Pi.single 1 1) 2 - L (Pi.single 1 1) 0 * L (Pi.single 0 1) 1 * L (Pi.single 2 1) 2 + L (Pi.single 1 1) 0 *
      L (Pi.single 2 1) 1 * L (Pi.single 0 1) 2 + L (Pi.single 2 1) 0 * L (Pi.single 0 1) 1 * L (Pi.single 1 1) 2 -
      L (Pi.single 2 1) 0 * L (Pi.single 1 1) 1 * L (Pi.single 0 1) 2 := by
  rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix', Matrix.det_fin_three]
  have h1 : ∀ m : Fin 3, (fun j' => if j' = m then (1 : ℝ) else 0) = Pi.single m 1 := fun m => by
    funext t; simp [Pi.single_apply]
  simp only [LinearMap.toMatrix'_apply, ContinuousLinearMap.coe_coe, h1]

end QOU.HyperbolicVolume.Neumann

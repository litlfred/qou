import QOU.BraidsAndKnots.NeumannFrames.Stabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnForm
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue

/-!
# `isUnitary_inv_mul`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.PoincareOrigin QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

theorem isUnitary_inv_mul {g h : SL2C} {p : Fin 3 → ℝ} (hg : g • origin = p) (hh : h • origin = p) : IsUnitary (g⁻¹ * h) :=
  isUnitary_of_smul_origin (by rw [mul_smul, hh, ← hg, inv_smul_smul])

end QOU.HyperbolicVolume.Neumann

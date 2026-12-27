import QOU.BraidsAndKnots.NeumannFrames.Stabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnForm
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue
import QOU.BraidsAndKnots.NeumannFrames.IsUnitaryInvMul

/-!
# `logDeriv_mul_left`

Archimedean step: T1 logDeriv_mul_left
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.PoincareOrigin QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

theorem logDeriv_mul_left (k : SL2C) {g : (Fin 3 → ℝ) → SL2C} {y : Fin 3 → ℝ} (hg : ∀ i j, DifferentiableAt ℝ (fun q => g q i j) y)
    (hkg : ∀ i j, DifferentiableAt ℝ (fun q => (k * g q) i j) y) (m i : Fin 3) : logDeriv (fun q => k * g q) y m i = logDeriv g y m i := by
  rw [logDeriv_of_comp (β' := fun q => k * g q) (β := g) (φ := fun q => q) k (hasFDerivAt_id y) hkg hg (Eventually.of_forall fun q => rfl) m]
  fin_cases m <;> simp

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.GaugeDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem

/-!
# The logarithms of the linear forms for two frames that differ by a rotation: `diagAt_eq_sum`

Archimedean step: T3 diagAt_eq_sum
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The connection form on a vector. -/
theorem diagAt_eq_sum (β : (Fin 3 → ℝ) → SL2C) (p w : Fin 3 → ℝ) : diagAt β p w = ∑ i, diagForm β p i * (w i : ℂ) := by
  have h3 : w = ∑ i, w i • (Pi.single i (1 : ℝ) : Fin 3 → ℝ) := by
    funext k; simp [Finset.sum_apply, Pi.single_apply]
  have h4 : ∀ i, diagForm β p i = diagAt β p (Pi.single i 1) := fun _ => rfl
  simp only [h4]
  conv_lhs => rw [h3]
  simp only [diagAt, formH, Fin.sum_univ_three, map_add, map_smul, Complex.real_smul]
  ring

end QOU.HyperbolicVolume.Neumann

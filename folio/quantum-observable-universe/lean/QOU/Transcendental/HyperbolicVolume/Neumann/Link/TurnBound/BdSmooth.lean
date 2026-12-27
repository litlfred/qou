import QOU.Transcendental.HyperbolicVolume.Neumann.LiftOfContDiff
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.BdTail

/-!
# `bd_smooth`

The bounds for a smooth map.

Archimedean step: T1 bd_smooth
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

/-- The bounds for a smooth map. -/
theorem bd_smooth (hK : IsCompact K) {β : (Fin 3 → ℝ) → SL2C} (hβ : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y) :
    (∀ i j, Bd K fun y => β y i j) ∧ (∀ m i j, Bd K fun y => partialDeriv β y m i j) ∧ (∀ m i, Bd K fun y => logDeriv β y m i) ∧
      Bd K (density β) := by
  refine ⟨fun i j => Bd.of_continuousOn hK fun y hy => (hβ y hy i j).continuousAt.continuousWithinAt, fun m i j => ?_, fun m i => ?_, ?_⟩
  · refine Bd.of_continuousOn hK fun y hy => ContinuousAt.continuousWithinAt ?_
    exact ((ContinuousLinearMap.apply ℝ ℂ (Pi.single m (1 : ℝ) : Fin 3 → ℝ)).continuous.continuousAt).comp
      ((hβ y hy i j).fderiv_right (m := 1) (by norm_num)).continuousAt
  · exact Bd.of_continuousOn hK fun y hy => ((IsLift.of_contDiffAt (hβ y hy)).contDiffAt_logDeriv m i).continuousAt.continuousWithinAt
  · exact Bd.of_continuousOn hK fun y hy => (continuousAt_density (hβ y hy)).continuousWithinAt

end QOU.HyperbolicVolume.Neumann

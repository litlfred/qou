import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit.ContinuousAtPairVec

/-!
# `continuousAt_tail`

Archimedean step: T1 continuousAt_tail
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem continuousAt_tail {X : Type*} [TopologicalSpace X] {a : X → Fin 4 → ℝ} {x : X} (ha : ∀ i, ContinuousAt (fun y => a y i) x) (i : Fin 3) :
    ContinuousAt (fun y => tail (a y) i) x := by
  fin_cases i
  exacts [ha 1, ha 2, ha 3]

end QOU.HyperbolicVolume.Neumann

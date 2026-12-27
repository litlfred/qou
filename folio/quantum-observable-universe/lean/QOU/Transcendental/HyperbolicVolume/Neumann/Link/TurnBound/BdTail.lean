import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.BdPairVec

/-!
# `bd_tail`

Archimedean step: T1 bd_tail
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

theorem bd_tail {x : (Fin 3 → ℝ) → Fin 4 → ℝ} (hx : ∀ i, Bd K fun y => x y i) (i : Fin 3) : Bd K fun y => tail (x y) i := by
  fin_cases i
  exacts [hx 1, hx 2, hx 3]

end QOU.HyperbolicVolume.Neumann

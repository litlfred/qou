import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.BdSmooth

/-!
# `bd_mixed`

Archimedean step: T1 bd_mixed
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

theorem bd_mixed {b g : (Fin 3 → ℝ) → SL2C} (hb : ∀ m i, Bd K fun y => logDeriv b y m i) (hg : ∀ m i, Bd K fun y => logDeriv g y m i)
    (m l : Fin 3) : Bd K (mixed b g m l) := by
  have h : ∀ m l, Bd K fun y => tr (logDeriv b y m) (logDeriv g y l) := fun m l =>
    (((Bd.const 2).mul ((hb m 0).mul (hg l 0))).add ((hb m 1).mul (hg l 2))).add ((hb m 2).mul (hg l 1))
  exact (h m l).sub (h l m)

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.BdCircle

/-!
# `bd_pairVec`

Archimedean step: T1 bd_pairVec
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

theorem bd_pairVec {a b : (Fin 3 → ℝ) → ℂ} (ha : Bd K a) (hb : Bd K b) (i : Fin 4) : Bd K fun y => pairVec (a y) (b y) i := by
  fin_cases i
  exacts [ha.re, ha.im, hb.re, hb.im]

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.BdMixed

/-!
# `bd_quat`

Archimedean step: T1 bd_quat
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

theorem bd_quat {g : (Fin 3 → ℝ) → SL2C} (hg : ∀ i j, Bd K fun y => g y i j) (u : (Fin 3 → ℝ) → Circle) (i : Fin 4) :
    Bd K fun y => quat (g y * rotation (u y)) i := by
  simp only [quat_mul_rotation]
  exact bd_pairVec ((hg 0 0).mul (bd_circle u).1) ((hg 0 1).mul (bd_circle u).2) i

end QOU.HyperbolicVolume.Neumann

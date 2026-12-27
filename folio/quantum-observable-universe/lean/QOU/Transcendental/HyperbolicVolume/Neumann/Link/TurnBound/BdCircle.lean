import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.BdTri

/-!
# `bd_circle`

Archimedean step: T1 bd_circle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

theorem bd_circle (u : (Fin 3 → ℝ) → Circle) : (Bd K fun y => (u y : ℂ)) ∧ Bd K fun y => star (u y : ℂ) :=
  ⟨⟨1, zero_le_one, fun y _ _ => (Circle.norm_coe _).le⟩, 1, zero_le_one, fun y _ _ => by rw [norm_star]; exact (Circle.norm_coe _).le⟩

end QOU.HyperbolicVolume.Neumann

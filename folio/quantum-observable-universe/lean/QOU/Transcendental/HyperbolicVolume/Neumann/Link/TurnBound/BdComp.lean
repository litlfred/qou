import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff

/-!
# `Bd.comp`

Archimedean step: T1 Bd.comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

theorem Bd.comp {f : (Fin 3 → ℝ) → ℝ} (hf : Bd K f) {F : ℝ → ℝ} (hF : Continuous F) : Bd K fun y => F (f y) := by
  obtain ⟨C, h0, h⟩ := hf
  obtain ⟨M, hM⟩ := (isCompact_Icc (a := -C) (b := C)).exists_bound_of_continuousOn hF.continuousOn
  exact ⟨max M 0, le_max_right _ _, fun y hy h1 => (hM _ (abs_le.1 (h y hy h1))).trans (le_max_left _ _)⟩

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff.RotationNeg

/-!
# `sameFrame_mul_rotation`

Archimedean step: T1 sameFrame_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem sameFrame_mul_rotation (g : SL2C) {u v : Circle} {w : ℂ} (hw : w ≠ 0) (hu : (u : ℂ) ^ 2 * ‖w‖ = w) (hv : (v : ℂ) ^ 2 * ‖w‖ = w) :
    SameFrame (g * rotation u) (g * rotation v) := by
  rcases eq_or_neg_of_sq hw hu hv with rfl | h
  · exact Or.inl rfl
  · exact Or.inr (by rw [rotation_neg h, mul_neg])

end QOU.HyperbolicVolume.Neumann

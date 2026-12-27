import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation
import QOU.BraidsAndKnots.NeumannFrames.Quat

/-!
# `quat_mul_rotation`

Archimedean step: T1 quat_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The four real coordinates of two complex numbers. -/
def pairVec (a b : ℂ) : Fin 4 → ℝ := ![a.re, a.im, b.re, b.im]

theorem quat_mul_rotation (g : SL2C) (u : Circle) : quat (g * rotation u) = pairVec (g 0 0 * u) (g 0 1 * star (u : ℂ)) := by
  obtain ⟨h0, h1⟩ := mul_rotation_entry g u 0
  rw [quat, h0, h1]; rfl

end QOU.HyperbolicVolume.Neumann

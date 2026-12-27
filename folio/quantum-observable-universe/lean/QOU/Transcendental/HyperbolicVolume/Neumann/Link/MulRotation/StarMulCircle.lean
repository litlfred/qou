import QOU.Transcendental.HyperbolicVolume.Neumann.DivMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.MulRotationEntry

/-!
# `star_mul_circle`

Archimedean step: T1 star_mul_circle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem star_mul_circle (u : Circle) : star (u : ℂ) * u = 1 := by
  have := Complex.mul_conj (u : ℂ)
  rw [mul_comm]; simpa [Complex.normSq_eq_norm_sq] using this

end QOU.HyperbolicVolume.Neumann

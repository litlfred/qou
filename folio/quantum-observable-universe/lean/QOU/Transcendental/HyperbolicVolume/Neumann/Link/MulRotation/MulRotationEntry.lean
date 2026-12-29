import QOU.Transcendental.HyperbolicVolume.Neumann.DivMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.RotationEntries

/-!
# `mul_rotation_entry`

Archimedean step: T1 mul_rotation_entry
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem mul_rotation_entry (g : SL2C) (u : Circle) (i : Fin 2) : (g * rotation u) i 0 = g i 0 * u ∧ (g * rotation u) i 1 = g i 1 * star (u : ℂ) := by
  obtain ⟨h1, h2, h3, h4⟩ := rotation_entries u
  constructor
  · rw [mul_entry, h1, h3, mul_zero, add_zero]
  · rw [mul_entry, h2, h4, mul_zero, zero_add]

end QOU.HyperbolicVolume.Neumann

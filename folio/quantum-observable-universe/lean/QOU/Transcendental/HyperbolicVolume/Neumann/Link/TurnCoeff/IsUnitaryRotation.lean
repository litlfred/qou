import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff.PoleFieldMulRotation

/-!
# `isUnitary_rotation`

Archimedean step: T1 isUnitary_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem isUnitary_rotation (u : Circle) : IsUnitary (rotation u) := by
  obtain ⟨h1, h2, h3, h4⟩ := rotation_entries u
  exact ⟨by rw [h3, h2, star_zero, neg_zero], by rw [h4, h1]⟩

end QOU.HyperbolicVolume.Neumann

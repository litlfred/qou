import QOU.Transcendental.HyperbolicVolume.Neumann.DivMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle

/-!
# `rotation_entries`

Archimedean step: T1 rotation_entries
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem rotation_entries (u : Circle) : rotation u 0 0 = u ∧ rotation u 0 1 = 0 ∧ rotation u 1 0 = 0 ∧ rotation u 1 1 = star (u : ℂ) :=
  slMk_entries _ _ _ _ _

end QOU.HyperbolicVolume.Neumann

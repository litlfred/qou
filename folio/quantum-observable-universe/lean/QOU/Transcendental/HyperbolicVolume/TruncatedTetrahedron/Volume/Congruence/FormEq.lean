import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.Defs

/-!
# Truncated tetrahedra with the same angles are congruent: `form_eq`

A step of `Congruence.lean`.

Archimedean step: T3 form_eq
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem form_eq (P R : Vec) : form P R = -Bf (toL P) (toL R) := by simp only [form, Bf, toL]; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

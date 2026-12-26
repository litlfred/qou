import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs

/-!
# The critical point of the phase function: `bOf_eq`

A step of `CriticalPoint.lean`.

Archimedean step: T3 bOf_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

theorem bOf_eq (θ : Fin 6 → ℝ) (x : ℝ) (j : Fin 4) : bOf θ x j = π * (qOf θ j - x) := by
  fin_cases j <;> rfl

end QOU.HyperbolicVolume.TruncatedTetrahedron

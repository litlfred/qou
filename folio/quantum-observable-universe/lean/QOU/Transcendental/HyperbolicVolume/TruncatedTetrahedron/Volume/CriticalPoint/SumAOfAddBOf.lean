import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs

/-!
# The critical point of the phase function: `sum_aOf_add_bOf`

A step of `CriticalPoint.lean`.

Archimedean step: T3 sum_aOf_add_bOf
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

theorem sum_aOf_add_bOf (θ : Fin 6 → ℝ) (x : ℝ) : ∑ i, aOf θ x i + ∑ j, bOf θ x j = 2 * π := by
  simp only [aOf, bOf, triSum, sqSum, Fin.sum_univ_four, Fin.sum_univ_three, triple, square]
  simp
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

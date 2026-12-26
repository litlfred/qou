import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs

/-!
# The critical point of the phase function: `phase_eq`

A step of `CriticalPoint.lean`.

Archimedean step: T3 phase_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

theorem phase_eq (θ : Fin 6 → ℝ) (x : ℝ) :
    phase θ x = ∑ i, Lob (aOf θ x i) + ∑ j, Lob (bOf θ x j) := by
  have h : Lob (π * (2 - x)) = -Lob (π * x) := by
    rw [show π * (2 - x) = -(π * x) + π + π by ring, IdealTetrahedronConcavity.Lob_add_pi,
      IdealTetrahedronConcavity.Lob_add_pi, Lob_neg]
  rw [phase, Fin.sum_univ_four (fun j => Lob (bOf θ x j)), Fin.sum_univ_three]
  simp only [aOf]
  rw [show bOf θ x 0 = π * (sqSum θ 0 - x) from rfl, show bOf θ x 1 = π * (sqSum θ 1 - x) from rfl,
    show bOf θ x 2 = π * (sqSum θ 2 - x) from rfl, show bOf θ x 3 = π * (2 - x) from rfl, h]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

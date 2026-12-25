import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint

/-!
# The growth rate as a function of eight angles

In the eight angles `a i = π (x - T i)` and `b j = π (Q j - x)` the growth rate is
`2 Σ Λ(a i) + 2 Σ Λ(b j) - Σ Λ(a i + b j)`.

Archimedean step: T3 sixJRate_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

/-- The growth rate in the eight angles. -/
noncomputable def rate (a b : Fin 4 → ℝ) : ℝ :=
  2 * (∑ i, Lob (a i) + ∑ j, Lob (b j)) - ∑ i, ∑ j, Lob (a i + b j)

/-- **The growth rate in the eight angles.** -/
theorem sixJRate_eq (θ : Fin 6 → ℝ) (x : ℝ) : sixJRate θ x = rate (aOf θ x) (bOf θ x) := by
  have t0 : triSum θ 0 = θ 0 + θ 1 + θ 2 := by
    rw [triSum, Fin.sum_univ_three]; rfl
  have t1 : triSum θ 1 = θ 0 + θ 4 + θ 5 := by
    rw [triSum, Fin.sum_univ_three]; rfl
  have t2 : triSum θ 2 = θ 3 + θ 1 + θ 5 := by
    rw [triSum, Fin.sum_univ_three]; rfl
  have t3 : triSum θ 3 = θ 3 + θ 4 + θ 2 := by
    rw [triSum, Fin.sum_univ_three]; rfl
  have q0 : sqSum θ 0 = θ 0 + θ 3 + θ 1 + θ 4 := by
    rw [sqSum, Fin.sum_univ_four]; rfl
  have q1 : sqSum θ 1 = θ 0 + θ 3 + θ 2 + θ 5 := by
    rw [sqSum, Fin.sum_univ_four]; rfl
  have q2 : sqSum θ 2 = θ 1 + θ 4 + θ 2 + θ 5 := by
    rw [sqSum, Fin.sum_univ_four]; rfl
  have h3 : ∀ i, Lob (aOf θ x i + bOf θ x 3) = -Lob (π * triSum θ i) := fun i => by
    rw [aOf, show bOf θ x 3 = π * (2 - x) from rfl,
      show π * (x - triSum θ i) + π * (2 - x) = -(π * triSum θ i) + π + π by ring,
      IdealTetrahedronConcavity.Lob_add_pi, IdealTetrahedronConcavity.Lob_add_pi, Lob_neg]
  rw [sixJRate, phase_eq, rate]
  simp only [Fin.sum_univ_four, Fin.sum_univ_three, h3]
  rw [show triple 0 0 = 0 from rfl]
  rw [show triple 0 1 = 1 from rfl]
  rw [show triple 0 2 = 2 from rfl]
  rw [show triple 1 0 = 0 from rfl]
  rw [show triple 1 1 = 4 from rfl]
  rw [show triple 1 2 = 5 from rfl]
  rw [show triple 2 0 = 3 from rfl]
  rw [show triple 2 1 = 1 from rfl]
  rw [show triple 2 2 = 5 from rfl]
  rw [show triple 3 0 = 3 from rfl]
  rw [show triple 3 1 = 4 from rfl]
  rw [show triple 3 2 = 2 from rfl]
  rw [show Lob (π * (triSum θ 0 - 2 * θ 0)) = Lob (aOf θ x 1 + bOf θ x 2) from
        congrArg Lob (by rw [t0, aOf, t1, show bOf θ x 2 = π * (sqSum θ 2 - x) from rfl, q2]; ring),
      show Lob (π * (triSum θ 0 - 2 * θ 1)) = Lob (aOf θ x 2 + bOf θ x 1) from
        congrArg Lob (by rw [t0, aOf, t2, show bOf θ x 1 = π * (sqSum θ 1 - x) from rfl, q1]; ring),
      show Lob (π * (triSum θ 0 - 2 * θ 2)) = Lob (aOf θ x 3 + bOf θ x 0) from
        congrArg Lob (by rw [t0, aOf, t3, show bOf θ x 0 = π * (sqSum θ 0 - x) from rfl, q0]; ring),
      show Lob (π * (triSum θ 1 - 2 * θ 0)) = Lob (aOf θ x 0 + bOf θ x 2) from
        congrArg Lob (by rw [t1, aOf, t0, show bOf θ x 2 = π * (sqSum θ 2 - x) from rfl, q2]; ring),
      show Lob (π * (triSum θ 1 - 2 * θ 4)) = Lob (aOf θ x 3 + bOf θ x 1) from
        congrArg Lob (by rw [t1, aOf, t3, show bOf θ x 1 = π * (sqSum θ 1 - x) from rfl, q1]; ring),
      show Lob (π * (triSum θ 1 - 2 * θ 5)) = Lob (aOf θ x 2 + bOf θ x 0) from
        congrArg Lob (by rw [t1, aOf, t2, show bOf θ x 0 = π * (sqSum θ 0 - x) from rfl, q0]; ring),
      show Lob (π * (triSum θ 2 - 2 * θ 3)) = Lob (aOf θ x 3 + bOf θ x 2) from
        congrArg Lob (by rw [t2, aOf, t3, show bOf θ x 2 = π * (sqSum θ 2 - x) from rfl, q2]; ring),
      show Lob (π * (triSum θ 2 - 2 * θ 1)) = Lob (aOf θ x 0 + bOf θ x 1) from
        congrArg Lob (by rw [t2, aOf, t0, show bOf θ x 1 = π * (sqSum θ 1 - x) from rfl, q1]; ring),
      show Lob (π * (triSum θ 2 - 2 * θ 5)) = Lob (aOf θ x 1 + bOf θ x 0) from
        congrArg Lob (by rw [t2, aOf, t1, show bOf θ x 0 = π * (sqSum θ 0 - x) from rfl, q0]; ring),
      show Lob (π * (triSum θ 3 - 2 * θ 3)) = Lob (aOf θ x 2 + bOf θ x 2) from
        congrArg Lob (by rw [t3, aOf, t2, show bOf θ x 2 = π * (sqSum θ 2 - x) from rfl, q2]; ring),
      show Lob (π * (triSum θ 3 - 2 * θ 4)) = Lob (aOf θ x 1 + bOf θ x 1) from
        congrArg Lob (by rw [t3, aOf, t1, show bOf θ x 1 = π * (sqSum θ 1 - x) from rfl, q1]; ring),
      show Lob (π * (triSum θ 3 - 2 * θ 2)) = Lob (aOf θ x 0 + bOf θ x 0) from
        congrArg Lob (by rw [t3, aOf, t0, show bOf θ x 0 = π * (sqSum θ 0 - x) from rfl, q0]; ring)]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron

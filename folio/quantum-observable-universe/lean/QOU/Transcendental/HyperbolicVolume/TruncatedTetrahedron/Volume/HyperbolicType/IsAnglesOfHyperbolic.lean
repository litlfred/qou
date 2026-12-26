import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.HyperbolicType.Defs

/-!
# Colours of hyperbolic type: `isAngles_of_hyperbolic`

A step of `HyperbolicType.lean`.

Archimedean step: T3 isAngles_of_hyperbolic
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real

/-- **The dihedral angles.** -/
theorem isAngles_of_hyperbolic {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) : IsAngles (angle θ) := by
  refine ⟨fun e => abs_nonneg _, fun i => ?_⟩
  obtain ⟨h1, h2, h3⟩ := h.2 i
  have k0 := h3 0
  have k1 := h3 1
  have k2 := h3 2
  rw [Fin.sum_univ_three] at h1 h2 k0 k1 k2 ⊢
  simp only [angle, abs_mul (2 * π), abs_of_pos two_pi_pos]
  have := abs_add_three_lt (a := θ (triple i 0) - 1 / 2) (b := θ (triple i 1) - 1 / 2)
    (c := θ (triple i 2) - 1 / 2) (r := 1 / 2) (by linarith) (by linarith) (by linarith [k0.2])
    (by linarith [k0.1]) (by linarith [k1.2]) (by linarith [k1.1]) (by linarith [k2.2])
    (by linarith [k2.1])
  nlinarith [pi_pos]

end QOU.HyperbolicVolume.TruncatedTetrahedron

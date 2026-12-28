import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.EisOdd

/-!
# The expansion of the Weierstrass function at `0`: `norm_term_sub_le`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `norm_term_sub_le`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The Taylor expansion of a summand up to order `4`. -/
theorem norm_term_sub_le {z w : ℂ} (hz : ‖z‖ ≤ 1) (hw : 2 < ‖w‖) :
    ‖((z - w) ^ 2)⁻¹ - (w ^ 2)⁻¹ - (2 * z * (w ^ 3)⁻¹ + 3 * z ^ 2 * (w ^ 4)⁻¹ +
      4 * z ^ 3 * (w ^ 5)⁻¹ + 5 * z ^ 4 * (w ^ 6)⁻¹)‖ ≤ 44 * ‖z‖ ^ 5 * (‖w‖ ^ 3)⁻¹ := by
  have hw0 : 0 < ‖w‖ := by linarith
  have hw' : w ≠ 0 := norm_pos_iff.1 hw0
  have h1 : ‖w‖ / 2 ≤ ‖z - w‖ := by
    have := norm_sub_norm_le w z
    rw [norm_sub_rev] at this
    linarith
  have h0 : z - w ≠ 0 := norm_pos_iff.1 (by linarith)
  have e : ((z - w) ^ 2)⁻¹ - (w ^ 2)⁻¹ - (2 * z * (w ^ 3)⁻¹ + 3 * z ^ 2 * (w ^ 4)⁻¹ +
      4 * z ^ 3 * (w ^ 5)⁻¹ + 5 * z ^ 4 * (w ^ 6)⁻¹) =
      z ^ 5 * (6 * w - 5 * z) / ((z - w) ^ 2 * w ^ 6) := by
    field_simp; ring
  have h2 : ‖6 * w - 5 * z‖ ≤ 11 * ‖w‖ := by
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul, norm_mul]; norm_num; linarith
  have h3 : 1 ≤ ‖w‖ ^ 2 := one_le_pow₀ (by linarith)
  rw [e, norm_div, norm_mul, norm_mul, norm_pow, norm_pow, norm_pow, div_le_iff₀ (by positivity)]
  calc ‖z‖ ^ 5 * ‖6 * w - 5 * z‖ ≤ ‖z‖ ^ 5 * (11 * ‖w‖) := by gcongr
    _ ≤ ‖z‖ ^ 5 * (11 * ‖w‖) * ‖w‖ ^ 4 := by
      refine le_mul_of_one_le_right (by positivity) (one_le_pow₀ (by linarith))
    _ = 44 * ‖z‖ ^ 5 * (‖w‖ ^ 3)⁻¹ * ((‖w‖ / 2) ^ 2 * ‖w‖ ^ 6) := by field_simp; ring
    _ ≤ _ := by gcongr

end

end MathlibExt.ModularInvariantOrbits

import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeIsOpenOff

/-!
# The Weierstrass function of a lattice: `norm_term_le`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `norm_term_le`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The bound for the summands at the lattice points far from `0`. -/
theorem norm_term_le {R : ℝ} (hR : 0 < R) {z w : ℂ} (hz : ‖z‖ ≤ R) (hw : 2 * R < ‖w‖) :
    ‖((z - w) ^ 2)⁻¹ - (w ^ 2)⁻¹‖ ≤ 10 * R * (‖w‖ ^ 3)⁻¹ := by
  have hw0 : 0 < ‖w‖ := by linarith
  have h1 : ‖w‖ / 2 ≤ ‖z - w‖ := by
    have := norm_sub_norm_le w z
    rw [norm_sub_rev] at this
    linarith
  have h0 : z - w ≠ 0 := norm_pos_iff.1 (by linarith)
  have hw' : w ≠ 0 := norm_pos_iff.1 hw0
  have e : ((z - w) ^ 2)⁻¹ - (w ^ 2)⁻¹ = z * (2 * w - z) / ((z - w) ^ 2 * w ^ 2) := by
    field_simp; ring
  have h2 : ‖2 * w - z‖ ≤ 5 / 2 * ‖w‖ := by
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul]; norm_num; linarith
  rw [e, norm_div, norm_mul, norm_mul, norm_pow, norm_pow, div_le_iff₀ (by positivity)]
  calc ‖z‖ * ‖2 * w - z‖ ≤ R * (5 / 2 * ‖w‖) := by gcongr
    _ = 10 * R * (‖w‖ ^ 3)⁻¹ * ((‖w‖ / 2) ^ 2 * ‖w‖ ^ 2) := by field_simp; ring
    _ ≤ _ := by gcongr

end

end MathlibExt.ModularInvariantOrbits

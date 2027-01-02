import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeCountable

/-!
# The Weierstrass function of a lattice: `hasDerivAt_term`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `hasDerivAt_term`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem hasDerivAt_term {g : G} {z : ℂ} (hz : z ≠ ω g) :
    HasDerivAt (term ω g) (-2 * ((z - ω g) ^ 3)⁻¹) z := by
  have h0 : z - ω g ≠ 0 := sub_ne_zero.2 hz
  have h1 := ((((hasDerivAt_id z).sub_const (ω g)).pow 2).inv (pow_ne_zero 2 h0)).sub_const
    ((ω g) ^ 2)⁻¹
  refine h1.congr_deriv ?_
  simp only [id]
  field_simp; norm_num; ring

end

end MathlibExt.ModularInvariantOrbits

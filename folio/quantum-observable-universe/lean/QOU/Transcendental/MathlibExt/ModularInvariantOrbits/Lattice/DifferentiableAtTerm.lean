import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.NormTermLe

/-!
# The Weierstrass function of a lattice: `differentiableAt_term`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `differentiableAt_term`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem differentiableAt_term {g : G} {z : ℂ} (hz : z ≠ ω g) :
    DifferentiableAt ℂ (term ω g) z := by
  have : (z - ω g) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.2 hz)
  unfold term
  fun_prop (disch := assumption)

end

end MathlibExt.ModularInvariantOrbits

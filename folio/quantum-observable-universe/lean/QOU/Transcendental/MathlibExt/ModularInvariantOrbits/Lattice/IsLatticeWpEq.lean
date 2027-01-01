import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeConvergesToWp

/-!
# The Weierstrass function of a lattice: `IsLattice.wp_eq`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.wp_eq`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem IsLattice.wp_eq (h : IsLattice ω) (s : Finset G) (z : ℂ) :
    wp ω z = ∑ g ∈ s, term ω g z + ∑' g : {g // g ∉ s}, term ω g z :=
  ((h.summable_term z).sum_add_tsum_subtype_compl s).symm

end

end MathlibExt.ModularInvariantOrbits

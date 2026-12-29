import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeIsOpenOff
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeConvergesToTsum

/-!
# The Weierstrass function of a lattice: `IsLattice.convergesTo_wp`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.convergesTo_wp`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The value of the Weierstrass function is a pair of located cuts. -/
theorem IsLattice.convergesTo_wp (h : IsLattice ω) (z : ℂ) :
    QOU.Core.CutLimit.ConvergesTo (fun n : ℕ => (∑ g ∈ (h.finite n).toFinset, term ω g z).re)
        (wp ω z).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun n : ℕ => (∑ g ∈ (h.finite n).toFinset, term ω g z).im)
        (wp ω z).im := h.convergesTo_tsum (h.summable_term z)

end

end MathlibExt.ModularInvariantOrbits

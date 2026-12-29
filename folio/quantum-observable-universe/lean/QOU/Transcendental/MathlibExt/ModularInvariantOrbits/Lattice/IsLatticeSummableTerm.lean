import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeTail

/-!
# The Weierstrass function of a lattice: `IsLattice.summable_term`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.summable_term`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem IsLattice.summable_term (h : IsLattice ω) (z : ℂ) : Summable fun g => term ω g z := by
  obtain ⟨-, -, s, -, -, h2, -⟩ := h.tail 0 (R := ‖z‖ + 1) (by positivity)
  exact s.summable_compl_iff.1 (h2 z (by simp))

end

end MathlibExt.ModularInvariantOrbits

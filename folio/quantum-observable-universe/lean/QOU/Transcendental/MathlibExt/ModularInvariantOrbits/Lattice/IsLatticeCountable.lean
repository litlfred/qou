import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeExistsReg

/-!
# The Weierstrass function of a lattice: `IsLattice.countable`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.countable`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-! ### Periods -/

theorem IsLattice.countable (h : IsLattice ω) : Countable G := by
  have : (⋃ n : ℕ, {g | ‖ω g‖ ≤ n}).Countable :=
    Set.countable_iUnion fun n => (h.finite n).countable
  rw [← Set.countable_univ_iff]
  refine this.mono fun g _ => ?_
  obtain ⟨n, hn⟩ := exists_nat_ge ‖ω g‖
  exact Set.mem_iUnion.2 ⟨n, hn⟩

end

end MathlibExt.ModularInvariantOrbits

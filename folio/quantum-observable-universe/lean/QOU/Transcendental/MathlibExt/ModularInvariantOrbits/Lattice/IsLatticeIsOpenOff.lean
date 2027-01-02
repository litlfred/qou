import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeFinite

/-!
# The Weierstrass function of a lattice: `IsLattice.isOpen_off`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.isOpen_off`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The summand of the Weierstrass function. -/
def term (ω : G →+ ℂ) (g : G) (z : ℂ) : ℂ := ((z - ω g) ^ 2)⁻¹ - ((ω g) ^ 2)⁻¹

/-- The Weierstrass function of the lattice. The summand of `0` is `z ^ (-2)`. -/
def wp (ω : G →+ ℂ) (z : ℂ) : ℂ := ∑' g, term ω g z

/-- The points off the lattice. -/
def off (ω : G →+ ℂ) : Set ℂ := (Set.range ω)ᶜ

theorem IsLattice.isOpen_off (h : IsLattice ω) : IsOpen (off ω) := by
  rw [off, isOpen_compl_iff]
  have hl : LocallyFinite fun g => ({ω g} : Set ℂ) := fun z => by
    refine ⟨Metric.ball z 1, Metric.ball_mem_nhds _ one_pos, (h.finite (‖z‖ + 1)).subset ?_⟩
    rintro g ⟨x, rfl, hx⟩
    rw [Metric.mem_ball, dist_eq_norm] at hx
    have : ‖ω g‖ ≤ ‖ω g - z‖ + ‖z‖ := by simpa using norm_add_le (ω g - z) z
    show ‖ω g‖ ≤ _
    linarith
  simpa [Set.iUnion_singleton_eq_range] using hl.isClosed_iUnion fun g => isClosed_singleton

end

end MathlibExt.ModularInvariantOrbits

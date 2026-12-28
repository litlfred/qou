import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.DerivDerivWp

/-!
# A lattice is determined by `G₄` and `G₆`: `defect_add`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `defect_add`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The defect of the differential equation, extended by zero to the lattice. -/
def defect (ω : G →+ ℂ) : ℂ → ℂ :=
  Set.indicator (off ω) fun z => deriv (deriv (wp ω)) z - 6 * wp ω z ^ 2 + 30 * eis ω 4

theorem defect_add (h : IsLattice ω) (z : ℂ) (a : G) : defect ω (z + ω a) = defect ω z := by
  by_cases hz : z ∈ off ω
  · have h1 : ∀ w ∈ off ω, deriv (wp ω) (w + ω a) = deriv (wp ω) w := fun w hw => by
      rw [← deriv_comp_add_const]
      refine Filter.EventuallyEq.deriv_eq ?_
      filter_upwards [h.isOpen_off.mem_nhds hw] with v hv using h.wp_add hv a
    have h2 : deriv (deriv (wp ω)) (z + ω a) = deriv (deriv (wp ω)) z := by
      rw [← deriv_comp_add_const]
      refine Filter.EventuallyEq.deriv_eq ?_
      filter_upwards [h.isOpen_off.mem_nhds hz] with v hv using h1 v hv
    rw [defect, Set.indicator_of_mem hz, Set.indicator_of_mem (show z + ω a ∈ off ω from
      RangeComplement.add_mem hz a), h2, h.wp_add hz]
  · have hz' : z + ω a ∉ off ω := fun h1 => hz (by
      have := RangeComplement.add_mem h1 (-a)
      rwa [map_neg, add_neg_cancel_right] at this)
    rw [defect, Set.indicator_of_notMem hz, Set.indicator_of_notMem hz']

end

end MathlibExt.ModularInvariantOrbits

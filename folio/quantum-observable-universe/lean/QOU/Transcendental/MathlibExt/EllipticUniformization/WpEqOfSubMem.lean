/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeWpAdd

/-!
# The Weierstrass function and its derivative at points with a difference in the lattice

Archimedean step: T2 `IsLattice.wp_eq_of_sub_mem`
-/

set_option autoImplicit false

namespace MathlibExt.ModularInvariantOrbits

theorem IsLattice.wp_eq_of_sub_mem {G : Type*} [AddCommGroup G] {ω : G →+ ℂ} (h : IsLattice ω)
    {z w : ℂ} (hw : w ∈ off ω) (hz : z - w ∈ ω.range) :
    wp ω z = wp ω w ∧ deriv (wp ω) z = deriv (wp ω) w := by
  obtain ⟨g, hg⟩ := hz
  obtain rfl : z = w + ω g := by rw [hg]; ring
  refine ⟨h.wp_add hw g, ?_⟩
  rw [← deriv_comp_add_const]
  refine Filter.EventuallyEq.deriv_eq ?_
  filter_upwards [h.isOpen_off.mem_nhds hw] with x hx using h.wp_add hx g

end MathlibExt.ModularInvariantOrbits

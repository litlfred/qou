import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.IsLatticeDifferentiableDefect

/-!
# A lattice is determined by `G₄` and `G₆`: `IsLattice.deriv_deriv_eq`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.deriv_deriv_eq`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The differential equation** `℘'' = 6 ℘² - 30 G₄`. -/
theorem IsLattice.deriv_deriv_eq (h : IsLattice ω) {z : ℂ} (hz : z ∈ off ω) :
    deriv (deriv (wp ω)) z = 6 * wp ω z ^ 2 - 30 * eis ω 4 := by
  have hb : Bornology.IsBounded (Set.range (defect ω)) := by
    obtain ⟨R, hR⟩ := h.cover
    refine (((isCompact_closedBall (0 : ℂ) R).image
      h.differentiable_defect.continuous).isBounded).subset ?_
    rintro _ ⟨z, rfl⟩
    obtain ⟨g, hg⟩ := hR z
    refine ⟨z - ω g, by simpa using hg, ?_⟩
    rw [← defect_add h (z - ω g) g, sub_add_cancel]
  have h1 := h.differentiable_defect.apply_eq_apply_of_bounded hb z 0
  rw [defect, Set.indicator_of_mem hz, Set.indicator_of_notMem
          (show (0 : ℂ) ∉ off ω from RangeComplement.zero_notMem)] at h1
  linear_combination h1

end

end MathlibExt.ModularInvariantOrbits

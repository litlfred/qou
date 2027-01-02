/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeFinite

/-!
# A lattice is discrete

Archimedean step: T2 `IsLattice.isDiscreteGroup`
-/

set_option autoImplicit false

namespace MathlibExt.ModularInvariantOrbits

open MathlibExt.FormPrimitive

/-- A lattice has no small nonzero elements. -/
theorem IsLattice.isDiscreteGroup {G : Type*} [AddCommGroup G] {ω : G →+ ℂ} (h : IsLattice ω) :
    IsDiscreteGroup ω.range := by
  have h1 : (ω '' {g | ‖ω g‖ ≤ 1} \ {0}).Finite := ((h.finite 1).image ω).subset Set.diff_subset
  obtain ⟨ε, h2, h3⟩ := Metric.isOpen_iff.1 h1.isClosed.isOpen_compl 0 fun e => e.2 rfl
  refine ⟨min ε 1, lt_min h2 one_pos, ?_⟩
  rintro _ ⟨g, rfl⟩ hg
  by_contra h4
  exact h3 (mem_ball_zero_iff.2 (hg.trans_le (min_le_left _ _)))
    ⟨⟨g, (hg.trans_le (min_le_right _ _)).le, rfl⟩, h4⟩

end MathlibExt.ModularInvariantOrbits

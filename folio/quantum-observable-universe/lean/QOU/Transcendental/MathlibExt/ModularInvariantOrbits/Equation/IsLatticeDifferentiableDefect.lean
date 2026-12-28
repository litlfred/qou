import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.IsLatticeEventuallyOff

/-!
# A lattice is determined by `G₄` and `G₆`: `IsLattice.differentiable_defect`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.differentiable_defect`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The defect is holomorphic on the plane. -/
theorem IsLattice.differentiable_defect (h : IsLattice ω) : Differentiable ℂ (defect ω) := by
  have h0 : DifferentiableAt ℂ (defect ω) 0 := by
    obtain ⟨k, hk, e⟩ := h.exists_expansion
    have hu : AnalyticAt ℂ (fun z => 3 * eis ω 4 + 5 * eis ω 6 * z ^ 2 + z ^ 3 * k z) 0 := by
      fun_prop
    have h1 := deriv_deriv_wp hu e
    have h2 := deriv_deriv_pow_mul hu 0
    set u : ℂ → ℂ := fun z => 3 * eis ω 4 + 5 * eis ω 6 * z ^ 2 + z ^ 3 * k z with hu'
    have hu0 : u 0 = 3 * eis ω 4 := by simp [u]
    have h3 : defect ω =ᶠ[𝓝 0] fun z => 4 * z * deriv u z + z ^ 2 * deriv (deriv u) z -
        10 * u z - 6 * z ^ 4 * u z ^ 2 + 30 * eis ω 4 := by
      have h4 := h1.and ((h2.filter_mono nhdsWithin_le_nhds).and
        ((e.filter_mono nhdsWithin_le_nhds).and h.eventually_off))
      rw [eventually_nhdsWithin_iff] at h4
      filter_upwards [h4] with z hz
      by_cases hz0 : z = 0
      · subst hz0
        rw [defect, Set.indicator_of_notMem
          (show (0 : ℂ) ∉ off ω from RangeComplement.zero_notMem), hu0]; ring
      · obtain ⟨a1, a2, a3, a4⟩ := hz hz0
        rw [defect, Set.indicator_of_mem a4, a1, a3]
        simp only [zero_add, pow_zero, one_mul, Nat.cast_zero] at a2
        rw [a2]
        field_simp
        ring
    refine DifferentiableAt.congr_of_eventuallyEq ?_ h3
    have d0 := hu.differentiableAt
    have d1 := hu.deriv.differentiableAt
    have d2 := hu.deriv.deriv.differentiableAt
    fun_prop
  intro z
  by_cases hz : z ∈ off ω
  · have ha : AnalyticAt ℂ (wp ω) z :=
      DifferentiableOn.analyticAt (fun w hw => (h.differentiableAt_wp hw).differentiableWithinAt)
        (h.isOpen_off.mem_nhds hz)
    have d0 := ha.differentiableAt
    have d2 := ha.deriv.deriv.differentiableAt
    have h1 : DifferentiableAt ℂ
      (fun z => deriv (deriv (wp ω)) z - 6 * wp ω z ^ 2 + 30 * eis ω 4) z := by fun_prop
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [h.isOpen_off.mem_nhds hz] with w hw using Set.indicator_of_mem hw _
  · obtain ⟨a, rfl⟩ := not_not.1 hz
    have e : defect ω = fun z => defect ω (z - ω a) := funext fun z => by
      rw [← defect_add h (z - ω a) a, sub_add_cancel]
    rw [e]
    refine DifferentiableAt.comp (ω a) (g := defect ω) ?_ (by fun_prop)
    simpa using h0

end

end MathlibExt.ModularInvariantOrbits

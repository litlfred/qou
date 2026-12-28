import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeDifferentiableAtWp

/-!
# The Weierstrass function of a lattice: `IsLattice.exists_reg`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.exists_reg`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- At a lattice point, the Weierstrass function without its polar term is holomorphic. -/
theorem IsLattice.exists_reg (h : IsLattice ω) (a : G) :
    ∃ f : ℂ → ℂ, AnalyticAt ℂ f (ω a) ∧
      ∀ z, wp ω z = ((z - ω a) ^ 2)⁻¹ + f z := by
  obtain ⟨t, ha, s, rfl, -, -, h3⟩ := h.tail a (R := ‖ω a‖ + 1) (by positivity)
  refine ⟨fun z => -((ω a) ^ 2)⁻¹ + (∑ g ∈ t, term ω g z +
    ∑' g : {g // g ∉ t.cons a ha}, term ω g z), ?_, fun z => ?_⟩
  · refine analyticAt_const.add ((Finset.analyticAt_fun_sum _ fun g hg => ?_).add ?_)
    · have h0 : ω a - ω g ≠ 0 := sub_ne_zero.2 fun e => ha (by rwa [← h.inj e] at hg)
      exact (((analyticAt_id.sub analyticAt_const).pow 2).inv (pow_ne_zero 2 h0)).sub
        analyticAt_const
    · exact h3.analyticAt (Metric.isOpen_ball.mem_nhds (by simp))
  · rw [h.wp_eq (t.cons a ha), Finset.sum_cons, term]; ring

end

end MathlibExt.ModularInvariantOrbits

import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.DefectAdd

/-!
# A lattice is determined by `G₄` and `G₆`: `IsLattice.eventually_off`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.eventually_off`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem IsLattice.eventually_off (h : IsLattice ω) : ∀ᶠ z in 𝓝[≠] (0 : ℂ), z ∈ off ω := by
  obtain ⟨t, h0, s, rfl, hs, -, -⟩ := h.tail 0 (R := 1) one_pos
  have h1 : ∀ᶠ z in 𝓝 (0 : ℂ), ∀ g ∈ t, z ≠ ω g := by
    rw [Filter.eventually_all_finset]
    exact fun g hg => isOpen_ne.mem_nhds fun e =>
      h0 (by rwa [h.inj (e.symm.trans (map_zero ω).symm)] at hg)
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds h1,
    nhdsWithin_le_nhds (Metric.ball_mem_nhds (0 : ℂ) one_pos)] with z hz h2 h3
  rintro ⟨g, rfl⟩
  by_cases hg : g ∈ t.cons 0 h0
  · rcases Finset.mem_cons.1 hg with rfl | hg
    · exact hz (map_zero ω)
    · exact h2 g hg rfl
  · have := hs g hg
    have := mem_ball_zero_iff.1 h3
    linarith

end

end MathlibExt.ModularInvariantOrbits

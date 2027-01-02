import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.IsLatticeWpEventuallyEq

/-!
# A lattice is determined by `G₄` and `G₆`: `IsLattice.range_subset`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.range_subset`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

variable {G' : Type*} [AddCommGroup G'] {ω' : G' →+ ℂ}

/-- **A lattice is determined by `G₄` and `G₆`.** -/
theorem IsLattice.range_subset (h : IsLattice ω) (h' : IsLattice ω') (h4 : eis ω 4 = eis ω' 4)
    (h6 : eis ω 6 = eis ω' 6) : Set.range ω ⊆ Set.range ω' := by
  haveI := h.countable
  haveI := h'.countable
  set U : Set ℂ := (Set.range ω ∪ Set.range ω')ᶜ with hU
  have hUo : IsOpen U := by
    rw [hU, Set.compl_union]; exact h.isOpen_off.inter h'.isOpen_off
  have hUc : IsPreconnected U := by
    refine (Set.Countable.isConnected_compl_of_one_lt_rank ?_
      ((Set.countable_range ω).union (Set.countable_range ω'))).isPreconnected
    rw [Complex.rank_real_complex]; norm_num
  have hUs : ∀ z ∈ U, z ∈ off ω ∧ z ∈ off ω' := fun z hz => by
    rw [hU, Set.compl_union] at hz; exact hz
  have a1 : AnalyticOnNhd ℂ (wp ω) U := fun z hz =>
    DifferentiableOn.analyticAt (fun w hw => (h.differentiableAt_wp hw).differentiableWithinAt)
      (h.isOpen_off.mem_nhds (hUs z hz).1)
  have a2 : AnalyticOnNhd ℂ (wp ω') U := fun z hz =>
    DifferentiableOn.analyticAt (fun w hw => (h'.differentiableAt_wp hw).differentiableWithinAt)
      (h'.isOpen_off.mem_nhds (hUs z hz).2)
  have hE : Set.EqOn (wp ω) (wp ω') U := by
    have h1 := (Filter.Eventually.eventually_nhds (h.wp_eventuallyEq h' h4 h6)).filter_mono
      (nhdsWithin_le_nhds (s := {(0 : ℂ)}ᶜ))
    obtain ⟨z, hz, hz1, hz2⟩ := (h1.and (h.eventually_off.and h'.eventually_off)).exists
    exact a1.eqOn_of_preconnected_of_eventuallyEq a2 hUc
      (by rw [hU, Set.compl_union]; exact ⟨hz1, hz2⟩) hz
  rintro _ ⟨a, rfl⟩
  by_contra ha
  -- near `ω a` one function is bounded and the other is not
  obtain ⟨f, hf, e⟩ := h.exists_reg a
  have hc := (h'.differentiableAt_wp ha).continuousAt
  have h1 : Tendsto (fun z => (z - ω a) ^ 2 * (wp ω' z - f z)) (𝓝[≠] (ω a)) (𝓝 0) := by
    have hf' := hf.continuousAt
    have : ContinuousAt (fun z => (z - ω a) ^ 2 * (wp ω' z - f z)) (ω a) := by fun_prop
    have h2 := this.tendsto
    rw [sub_self, zero_pow two_ne_zero, zero_mul] at h2
    exact h2.mono_left nhdsWithin_le_nhds
  refine one_ne_zero (tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) h1)
  have h3 : ∀ᶠ z in 𝓝[≠] (ω a), z ∈ off ω := by
    have h4 := h.eventually_off
    rw [eventually_nhdsWithin_iff] at h4 ⊢
    have h5 : Tendsto (fun z => z - ω a) (𝓝 (ω a)) (𝓝 0) := by
      have : ContinuousAt (fun z : ℂ => z - ω a) (ω a) := by fun_prop
      simpa using this.tendsto
    filter_upwards [h5.eventually h4] with z hz hz1
    have := RangeComplement.add_mem (hz (sub_ne_zero.2 hz1)) a
    rwa [sub_add_cancel] at this
  filter_upwards [self_mem_nhdsWithin, h3,
    nhdsWithin_le_nhds (h'.isOpen_off.mem_nhds ha)] with z hz hz1 hz2
  have h5 : z - ω a ≠ 0 := sub_ne_zero.2 hz
  rw [← hE (by rw [hU, Set.compl_union]; exact ⟨hz1, hz2⟩), e]
  field_simp
  ring

end

end MathlibExt.ModularInvariantOrbits

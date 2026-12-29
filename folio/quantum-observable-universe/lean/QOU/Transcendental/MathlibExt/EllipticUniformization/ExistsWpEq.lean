import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.IsLatticeDerivDerivEq

/-!
# The Weierstrass function takes every value

If `℘` misses the value `c`, then `1 / (℘ - c)`, extended by zero to the lattice, is an entire
periodic function. It is constant by Liouville's theorem, and it is zero at `0`.

Archimedean step: T2 `IsLattice.exists_wp_eq`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The Weierstrass function takes every value.** -/
theorem IsLattice.exists_wp_eq (h : IsLattice ω) (c : ℂ) : ∃ z ∈ off ω, wp ω z = c := by
  by_contra hc
  push_neg at hc
  set F : ℂ → ℂ := Set.indicator (off ω) fun z => (wp ω z - c)⁻¹ with hF
  have hd : Differentiable ℂ F := fun z => by
    by_cases hz : z ∈ off ω
    · have h1 : F =ᶠ[𝓝 z] fun z => (wp ω z - c)⁻¹ := by
        filter_upwards [h.isOpen_off.mem_nhds hz] with v hv using Set.indicator_of_mem hv _
      exact (((h.differentiableAt_wp hz).sub_const c).inv
          (sub_ne_zero.2 (hc z hz))).congr_of_eventuallyEq h1
    · obtain ⟨a, rfl⟩ := not_not.1 hz
      obtain ⟨f, hf, e⟩ := h.exists_reg a
      have hf1 := hf.differentiableAt
      have h0 : 1 + (ω a - ω a) ^ 2 * (f (ω a) - c) ≠ 0 := by simp
      have h1 : F =ᶠ[𝓝 (ω a)] fun z => (z - ω a) ^ 2 / (1 + (z - ω a) ^ 2 * (f z - c)) := by
        have h2 : ∀ᶠ z in 𝓝 (ω a), 1 + (z - ω a) ^ 2 * (f z - c) ≠ 0 := by
          have : ContinuousAt (fun z => 1 + (z - ω a) ^ 2 * (f z - c)) (ω a) := by
            have := hf.continuousAt
            fun_prop
          exact this.eventually_ne h0
        have h3 : ∀ᶠ z in 𝓝 (ω a), z ≠ ω a → z ∈ off ω := by
          have h4 := h.eventually_off
          rw [eventually_nhdsWithin_iff] at h4
          have h5 : Tendsto (fun z => z - ω a) (𝓝 (ω a)) (𝓝 0) := by
            have : ContinuousAt (fun z : ℂ => z - ω a) (ω a) := by fun_prop
            simpa using this.tendsto
          filter_upwards [h5.eventually h4] with z hz hz1
          have := RangeComplement.add_mem (hz (sub_ne_zero.2 hz1)) a
          rwa [sub_add_cancel] at this
        filter_upwards [h2, h3] with z hz2 hz3
        by_cases hza : z = ω a
        · rw [hza, hF, Set.indicator_of_notMem hz]; simp
        · have h6 : z - ω a ≠ 0 := sub_ne_zero.2 hza
          have h7 := sub_ne_zero.2 (hc z (hz3 hza))
          rw [hF, Set.indicator_of_mem (hz3 hza), eq_div_iff hz2, inv_mul_eq_iff_eq_mul₀ h7, e]
          field_simp
          ring
      refine DifferentiableAt.congr_of_eventuallyEq ?_ h1
      fun_prop (disch := assumption)
  have hp : ∀ z a, F (z + ω a) = F z := fun z a => by
    by_cases hz : z ∈ off ω
    · rw [hF, Set.indicator_of_mem hz, 
        Set.indicator_of_mem (show z + ω a ∈ off ω from RangeComplement.add_mem hz a), h.wp_add hz]
    · have hz' : z + ω a ∉ off ω := fun h1 => hz (by
        have := RangeComplement.add_mem h1 (-a)
        rwa [map_neg, add_neg_cancel_right] at this)
      rw [hF, Set.indicator_of_notMem hz, Set.indicator_of_notMem hz']
  have hb : Bornology.IsBounded (Set.range F) := by
    obtain ⟨R, hR⟩ := h.cover
    refine (((isCompact_closedBall (0 : ℂ) R).image hd.continuous).isBounded).subset ?_
    rintro _ ⟨z, rfl⟩
    obtain ⟨g, hg⟩ := hR z
    refine ⟨z - ω g, by simpa using hg, ?_⟩
    rw [← hp (z - ω g) g, sub_add_cancel]
  obtain ⟨z, hz⟩ := h.eventually_off.exists
  have h1 := hd.apply_eq_apply_of_bounded hb z 0
  rw [hF, Set.indicator_of_mem hz, Set.indicator_of_notMem
    (show (0 : ℂ) ∉ off ω from RangeComplement.zero_notMem), inv_eq_zero] at h1
  exact sub_ne_zero.2 (hc z hz) h1

end

end MathlibExt.ModularInvariantOrbits

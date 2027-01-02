import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.IsLatticeWpExpansion

/-!
# The expansion of the Weierstrass function at `0`: `exists_eq_pow_mul`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `exists_eq_pow_mul`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- An analytic function of order `z ^ 5` at `0` is divisible by `z ^ 5`. -/
theorem exists_eq_pow_mul {f : ℂ → ℂ} (hf : AnalyticAt ℂ f 0) (h : f =O[𝓝 0] fun z => z ^ 5) :
    ∃ k : ℂ → ℂ, AnalyticAt ℂ k 0 ∧ ∀ᶠ z in 𝓝 (0 : ℂ), f z = z ^ 5 * k z := by
  by_cases h0 : ∀ᶠ z in 𝓝 (0 : ℂ), f z = 0
  · exact ⟨fun _ => 0, analyticAt_const, h0.mono fun z hz => by rw [hz, mul_zero]⟩
  · obtain ⟨n, w, hw, hw0, e⟩ := hf.exists_eventuallyEq_pow_smul_nonzero_iff.2 h0
    simp only [sub_zero, smul_eq_mul] at e
    have hn : 5 ≤ n := by
      by_contra hn
      obtain ⟨C, hC⟩ := h.bound
      have h1 : Tendsto (fun z : ℂ => C * ‖z‖ ^ (5 - n)) (𝓝[≠] 0) (𝓝 0) := by
        have : ContinuousAt (fun z : ℂ => C * ‖z‖ ^ (5 - n)) 0 := by fun_prop
        have h2 := this.tendsto
        rw [norm_zero, zero_pow (by omega), mul_zero] at h2
        exact h2.mono_left nhdsWithin_le_nhds
      have h2 : Tendsto w (𝓝[≠] 0) (𝓝 0) := by
        refine squeeze_zero_norm' ?_ h1
        filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds e, nhdsWithin_le_nhds hC]
          with z hz e1 e2
        have hz' : 0 < ‖z‖ := norm_pos_iff.2 hz
        rw [e1, norm_mul, norm_pow, norm_pow, show 5 = n + (5 - n) by omega, pow_add,
          mul_left_comm] at e2
        exact le_of_mul_le_mul_left e2 (by positivity)
      exact hw0 (tendsto_nhds_unique (hw.continuousAt.tendsto.mono_left nhdsWithin_le_nhds) h2)
    refine ⟨fun z => z ^ (n - 5) * w z, (analyticAt_id.pow _).mul hw, e.mono fun z hz => ?_⟩
    rw [hz, ← mul_assoc, ← pow_add]; congr 2; omega

end

end MathlibExt.ModularInvariantOrbits

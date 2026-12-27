import QOU.Transcendental.MathlibExt.KhesinClosed.CurveRegularity.RegSum

/-!
# Curves with a bounded derivative off a countable set, and their straightening: `exists_delta`

One step towards `exists_straight`; see `CurveRegularity.lean`.

Archimedean step: T1 exists_delta
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {a : ℝ} {η η' : ℝ → E3}

/-- A small length for the straightening. -/
lemma exists_delta {T : Finset ℝ} {v : ℝ → E3} {ε : ℝ} (hε : 0 < ε)
    (hT0 : ∀ t ∈ T, t ∈ Ioo 0 a) (hv : ∀ t ∈ T, HasDerivAt η (v t) t) :
    ∃ δ > 0, (∀ t₀ ∈ T, ∀ t, |t - t₀| < 2 * δ →
      t ∈ Ioo 0 a ∧ ‖η t - η t₀ - (t - t₀) • v t₀‖ ≤ ε * |t - t₀|) ∧
      ∀ t₀ ∈ T, ∀ t₁ ∈ T, ∀ t, |t - t₀| < 2 * δ → |t - t₁| < 2 * δ → t₀ = t₁ := by
  have h1 : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ t₀ ∈ T, ∀ t, |t - t₀| < 2 * δ →
      t ∈ Ioo 0 a ∧ ‖η t - η t₀ - (t - t₀) • v t₀‖ ≤ ε * |t - t₀| := by
    rw [Finset.eventually_all]
    intro t₀ ht
    have h2 := (hasDerivAt_iff_isLittleO.1 (hv t₀ ht)).def hε
    obtain ⟨r, hr, h3⟩ := Metric.eventually_nhds_iff.1
      (h2.and (isOpen_Ioo.mem_nhds (hT0 t₀ ht)))
    filter_upwards [Ioo_mem_nhdsGT (half_pos hr)] with δ hδ t ht'
    obtain ⟨h4, h5⟩ := h3 (y := t) (by rw [Real.dist_eq]; linarith [hδ.2])
    exact ⟨h5, h4⟩
  have h2 : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ t₀ ∈ T, ∀ t₁ ∈ T, ∀ t, |t - t₀| < 2 * δ → |t - t₁| < 2 * δ →
      t₀ = t₁ := by
    rw [Finset.eventually_all]
    intro t₀ _
    rw [Finset.eventually_all]
    intro t₁ _
    by_cases h : t₀ = t₁
    · exact Eventually.of_forall fun _ _ _ _ => h
    · have h3 : 0 < |t₀ - t₁| := abs_pos.2 (sub_ne_zero.2 h)
      filter_upwards [Ioo_mem_nhdsGT (div_pos h3 (by norm_num : (0 : ℝ) < 4))] with δ hδ t h4 h5
      have h6 := abs_sub_le t₀ t t₁
      rw [abs_sub_comm t₀ t] at h6
      linarith [hδ.2]
  obtain ⟨δ, ⟨h3, h4⟩, h5⟩ := ((h1.and h2).and self_mem_nhdsWithin).exists
  exact ⟨δ, h5, h3, h4⟩

end MathlibExt.KhesinClosed

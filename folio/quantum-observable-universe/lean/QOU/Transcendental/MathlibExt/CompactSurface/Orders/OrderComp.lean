import QOU.Transcendental.MathlibExt.CompactSurface.Orders.TendstoNormalForm

/-!
# Orders do not depend on the coordinate: `order_comp`

One step towards `ordAt_comp`; see `Orders.lean`.

Archimedean step: T3 order_comp
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

section plane

/-- **The order of a function in another coordinate.** -/
theorem order_comp {f τ : ℂ → ℂ} {w₀ : ℂ} (hτ : AnalyticAt ℂ τ w₀) (hd : deriv τ w₀ ≠ 0)
    (hf : MeromorphicAt f (τ w₀)) : MeromorphicAt (fun w => f (τ w)) w₀ ∧
      meromorphicOrderAt (fun w => f (τ w)) w₀ = meromorphicOrderAt f (τ w₀) := by
  -- `τ w - τ w₀ = (w - w₀) k w`
  obtain ⟨k, hk, hk0, hkτ⟩ : ∃ k : ℂ → ℂ, AnalyticAt ℂ k w₀ ∧ k w₀ ≠ 0 ∧
      ∀ w, τ w - τ w₀ = (w - w₀) * k w := by
    obtain ⟨p, hp⟩ := hτ
    exact ⟨dslope τ w₀, ⟨_, hp.has_fpower_series_dslope_fslope⟩, by rwa [dslope_same],
      fun w => (sub_smul_dslope τ w₀ w).symm⟩
  have hne : ∀ᶠ w in 𝓝[≠] w₀, τ w ≠ τ w₀ := by
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (hk.continuousAt.eventually_ne hk0)] with w h1 h3 h4
    have h2 := hkτ w
    rw [h4, sub_self] at h2
    exact (mul_ne_zero (sub_ne_zero.2 h1) h3) h2.symm
  have htend : Tendsto τ (𝓝[≠] w₀) (𝓝[≠] (τ w₀)) :=
    tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      (hτ.continuousAt.tendsto.mono_left nhdsWithin_le_nhds) hne
  have hm : MeromorphicAt (fun w => f (τ w)) w₀ := hf.comp_analyticAt hτ
  refine ⟨hm, ?_⟩
  cases ho : meromorphicOrderAt f (τ w₀) with
  | top =>
    rw [meromorphicOrderAt_eq_top_iff] at ho ⊢
    exact htend.eventually ho
  | coe n =>
    obtain ⟨h, hh, hh0, hfh⟩ := (meromorphicOrderAt_eq_int_iff hf).1 ho
    refine (meromorphicOrderAt_eq_int_iff hm).2 ⟨fun w => k w ^ n * h (τ w),
      (hk.zpow hk0).mul (hh.comp hτ), mul_ne_zero (zpow_ne_zero _ hk0) hh0, ?_⟩
    filter_upwards [htend.eventually hfh] with w h1
    simp only [smul_eq_mul] at h1 ⊢
    rw [h1, hkτ, mul_zpow, mul_assoc]

end plane

end CompactSurface

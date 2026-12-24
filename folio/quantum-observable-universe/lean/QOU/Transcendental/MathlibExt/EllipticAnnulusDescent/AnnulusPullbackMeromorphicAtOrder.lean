import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.ExistsIntLogEq
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent

/-!
# `EllipticAnnulusDescent`, step 8 of 9: `annulusPullback_meromorphicAt_order`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 annulusPullback_meromorphicAt_order
-/

open Filter Topology

namespace EllipticAnnulusDescent

open Complex Real

/-- **Meromorphy and order transfer to the annulus.** For `f` meromorphic on
`ℂ` and `ω₁`-periodic (`ω₁ ≠ 0`), the pull-back is meromorphic at every
`w₀ ≠ 0`, and its order there equals the order of `f` at `(ω₁/2πi) · log w₀`. -/
theorem annulusPullback_meromorphicAt_order {f : ℂ → ℂ} {ω₁ : ℂ} (hω : ω₁ ≠ 0)
    (hmero : ∀ z, MeromorphicAt f z) (hper : Function.Periodic f ω₁)
    {w₀ : ℂ} (hw₀ : w₀ ≠ 0) :
    MeromorphicAt (annulusPullback f ω₁) w₀ ∧
      meromorphicOrderAt (annulusPullback f ω₁) w₀
        = meromorphicOrderAt f (ω₁ / (2 * π * I) * log w₀) := by
  obtain ⟨ℓ, hℓan, hℓd, hℓexp⟩ := exists_local_log hw₀
  set c : ℂ := ω₁ / (2 * π * I) with hc
  have hc0 : c ≠ 0 := div_ne_zero hω two_pi_I_ne_zero
  set φ : ℂ → ℂ := fun w => c * ℓ w with hφdef
  have hφ : AnalyticAt ℂ φ w₀ := analyticAt_const.mul hℓan
  have hφd : deriv φ w₀ ≠ 0 := by
    rw [((hℓd.const_mul c)).deriv]
    exact mul_ne_zero hc0 (inv_ne_zero hw₀)
  have heq : annulusPullback f ω₁ =ᶠ[𝓝 w₀] f ∘ φ :=
    annulusPullback_eventuallyEq hper hw₀ hℓexp
  have hmc : MeromorphicAt (f ∘ φ) w₀ := (hmero _).comp_analyticAt hφ
  refine ⟨hmc.congr (heq.symm.filter_mono nhdsWithin_le_nhds), ?_⟩
  rw [meromorphicOrderAt_congr (heq.filter_mono nhdsWithin_le_nhds),
    meromorphicOrderAt_comp_of_deriv_ne_zero (hmero _) hφ hφd]
  obtain ⟨n, hn⟩ := exists_int_log_eq (ω₁ := ω₁) hw₀ hℓexp.self_of_nhds
  rw [hn]
  -- order is invariant under translation by a period
  have hfun : f ∘ (fun z => z + n * ω₁) = f := funext fun z => (hper.int_mul n) z
  have hd : deriv (fun z : ℂ => z + n * ω₁) (φ w₀) ≠ 0 := by
    rw [deriv_add_const, deriv_id'']; exact one_ne_zero
  have := meromorphicOrderAt_comp_of_deriv_ne_zero (φ := fun z : ℂ => z + n * ω₁)
    (x := φ w₀) (hmero (φ w₀ + n * ω₁)) (analyticAt_id.add analyticAt_const) hd
  rw [hfun] at this
  exact this

end EllipticAnnulusDescent

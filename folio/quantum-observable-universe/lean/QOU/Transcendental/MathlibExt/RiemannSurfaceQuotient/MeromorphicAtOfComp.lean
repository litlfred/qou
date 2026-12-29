/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.AnalyticAtOfComp
import Mathlib.Analysis.Meromorphic.Basic

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `meromorphicAt_of_comp`

Archimedean step: T3 `meromorphicAt_of_comp`
-/

open Filter Topology

namespace RiemannSurfaceQuotient

/-- **A function that descends along a holomorphic map from a meromorphic function is meromorphic.** -/
theorem meromorphicAt_of_comp {f F T : ℂ → ℂ} {z : ℂ} (hf : AnalyticAt ℂ f z) (hF : MeromorphicAt F z)
    (hc : ¬ ∀ᶠ y in 𝓝 z, f y = f z) (h : T ∘ f =ᶠ[𝓝[≠] z] F) : MeromorphicAt T (f z) := by
  obtain ⟨n, hn⟩ := hF
  have hd : AnalyticAt ℂ (dslope f z) z := by
    obtain ⟨p, hp⟩ := hf
    exact ⟨_, hp.has_fpower_series_dslope_fslope⟩
  have hg := (hd.pow n).mul hn
  set g : ℂ → ℂ := fun y => dslope f z y ^ n * ((y - z) ^ n • F y) with hgdef
  have hg' : AnalyticAt ℂ g z := hg
  have hne : ∀ᶠ y in 𝓝[≠] z, f y ≠ f z := by
    have := (hf.sub analyticAt_const).eventually_eq_zero_or_eventually_ne_zero (f := fun y => f y - f z)
    exact (this.resolve_left fun h0 => hc (h0.mono fun y hy => sub_eq_zero.1 hy)).mono fun y hy => sub_ne_zero.1 hy
  let T' : ℂ → ℂ := Function.update (fun w => (w - f z) ^ n * T w) (f z) (g z)
  have T0 : T' (f z) = g z := Function.update_self (β := fun _ => ℂ) (f z) (g z) _
  have T1 : ∀ w, w ≠ f z → T' w = (w - f z) ^ n * T w := fun w hw => Function.update_of_ne (β := fun _ => ℂ) hw _ _
  have h1 : AnalyticAt ℂ T' (f z) := by
    refine analyticAt_of_comp hf hg' hc ?_
    have h2 := eventually_nhdsWithin_iff.1 (hne.and h)
    filter_upwards [h2] with y hy
    by_cases hyz : y = z
    · rw [hyz]; exact T0
    · obtain ⟨h3, h4⟩ := hy hyz
      have h5 : dslope f z y * (y - z) = f y - f z := by
        rw [dslope_of_ne _ hyz, slope_def_field, div_mul_cancel₀ _ (sub_ne_zero.2 hyz)]
      calc T' (f y) = (f y - f z) ^ n * T (f y) := T1 _ h3
        _ = g y := by rw [← h5, mul_pow, show T (f y) = F y from h4]; exact mul_assoc _ _ _
  have h2 : MeromorphicAt (fun w => T' w / (w - f z) ^ n) (f z) :=
    h1.meromorphicAt.div (((analyticAt_id.sub analyticAt_const).pow n).meromorphicAt)
  refine h2.congr ?_
  filter_upwards [self_mem_nhdsWithin] with w hw
  have h3 : (w - f z) ^ n ≠ 0 := pow_ne_zero _ (sub_ne_zero.2 hw)
  rw [T1 w hw, mul_div_cancel_left₀ _ h3]

end RiemannSurfaceQuotient

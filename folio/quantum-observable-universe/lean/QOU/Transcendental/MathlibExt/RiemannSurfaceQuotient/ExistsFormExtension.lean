/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.MeromorphicAtOfComp
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.EventuallyDerivNeZero
import Mathlib.Analysis.Meromorphic.NormalForm
import Mathlib.Analysis.Meromorphic.Order

set_option autoImplicit false

/-!
# A form that is holomorphic after a branched cover is holomorphic

Let `Q` be a holomorphic function near `z`, not constant. Let `g dw` be a form near `Q z` whose pullback `g(Q) Q' dz` is equal to a
holomorphic form `f dz` near `z`, except perhaps at `z`. Then `g` extends to a holomorphic function at `Q z`.

**Why.** `g` is meromorphic at `Q z`. If it had a pole of order `m + 1`, then `(w - Q z)^(m+1) g(w)` would have a limit that is not
zero. But at `w = Q y` this product is `(Q y - Q z)^m f(y)` times `(Q y - Q z) / Q'(y)`, and the last factor tends to zero.

Archimedean step: T3 `exists_form_extension`
-/

open Filter Topology

namespace RiemannSurfaceQuotient

theorem exists_form_extension {Q f g : ℂ → ℂ} {z : ℂ} (hQ : AnalyticAt ℂ Q z) (hf : AnalyticAt ℂ f z)
    (hc : ¬ ∀ᶠ y in 𝓝 z, Q y = Q z) (h : ∀ᶠ y in 𝓝[≠] z, g (Q y) * deriv Q y = f y) :
    ∃ g' : ℂ → ℂ, AnalyticAt ℂ g' (Q z) ∧ (∀ᶠ w in 𝓝[≠] (Q z), g w = g' w) ∧ ∀ᶠ y in 𝓝 z, g' (Q y) * deriv Q y = f y := by
  have hd := eventually_deriv_ne_zero hQ hc
  have hne : ∀ᶠ y in 𝓝[≠] z, Q y ≠ Q z := (hQ.eventually_eq_or_eventually_ne analyticAt_const).resolve_left hc
  have hQt : Tendsto Q (𝓝[≠] z) (𝓝[≠] (Q z)) :=
    tendsto_nhdsWithin_iff.2 ⟨hQ.continuousAt.tendsto.mono_left nhdsWithin_le_nhds, hne⟩
  have hg : MeromorphicAt g (Q z) := by
    refine meromorphicAt_of_comp hQ (hf.meromorphicAt.div hQ.deriv.meromorphicAt) hc ?_
    filter_upwards [h, hd] with y hy hy'
    exact (eq_div_iff hy').2 hy
  -- `(Q - Q z) / Q'` tends to zero
  have hlim : Tendsto (fun y => (Q y - Q z) / deriv Q y) (𝓝[≠] z) (𝓝 0) := by
    obtain ⟨n, v, hv, hv0, hev⟩ := (hQ.sub analyticAt_const).exists_eventuallyEq_pow_smul_nonzero_iff.2 fun h0 =>
      hc (h0.mono fun y hy => sub_eq_zero.1 hy)
    have hn : n ≠ 0 := by
      rintro rfl
      have := hev.self_of_nhds
      simp only [Pi.sub_apply, sub_self, pow_zero, one_smul] at this
      exact hv0 this.symm
    have h1 : ∀ᶠ y in 𝓝[≠] z, (Q y - Q z) / deriv Q y = (y - z) * v y / (n * v y + (y - z) * deriv v y) := by
      filter_upwards [nhdsWithin_le_nhds hev.eventually_nhds, nhdsWithin_le_nhds hv.eventually_analyticAt, self_mem_nhdsWithin]
        with y hy hvy hyz
      have h2 : Q y - Q z = (y - z) ^ n * v y := hy.self_of_nhds
      have h3 : deriv Q y = (y - z) ^ (n - 1) * (n * v y + (y - z) * deriv v y) := by
        have h4 : HasDerivAt (fun x => (x - z) ^ n * v x) (n * (y - z) ^ (n - 1) * 1 * v y + (y - z) ^ n * deriv v y) y :=
          (((hasDerivAt_id y).sub_const z).pow n).mul hvy.differentiableAt.hasDerivAt
        have h5 : (fun x => Q x - Q z) =ᶠ[𝓝 y] fun x => (x - z) ^ n * v x := hy
        rw [← deriv_sub_const (f := Q) (Q z), h5.deriv_eq, h4.deriv]
        obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
        simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel, pow_succ]
        ring
      have h6 : (y - z) ^ (n - 1) ≠ 0 := pow_ne_zero _ (sub_ne_zero.2 hyz)
      have h7 : (y - z) ^ n * v y = (y - z) ^ (n - 1) * ((y - z) * v y) := by
        obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
        simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel, pow_succ]
        ring
      rw [h2, h3, h7, mul_div_mul_left _ _ h6]
    refine Tendsto.congr' (h1.mono fun y hy => hy.symm) ?_
    have h8 : ContinuousAt (fun y => (y - z) * v y / (n * v y + (y - z) * deriv v y)) z := by
      refine ContinuousAt.div ?_ ?_ ?_
      · exact (continuousAt_id.sub continuousAt_const).mul hv.continuousAt
      · exact (continuousAt_const.mul hv.continuousAt).add ((continuousAt_id.sub continuousAt_const).mul hv.deriv.continuousAt)
      · simpa using ⟨hn, hv0⟩
    have h9 := h8.tendsto
    simp only [sub_self, zero_mul, zero_div] at h9
    exact h9.mono_left nhdsWithin_le_nhds
  have hord : 0 ≤ meromorphicOrderAt g (Q z) := by
    by_contra hlt
    rw [not_le] at hlt
    obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 hlt.ne_top
    obtain ⟨G, hG, hG0, hGev⟩ := (meromorphicOrderAt_eq_int_iff hg).1 hn.symm
    have hn0 : n < 0 := by rw [← hn] at hlt; exact_mod_cast hlt
    obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = -((m : ℤ) + 1) := ⟨(-n - 1).toNat, by omega⟩
    have h1 : Tendsto (fun y => (Q y - Q z) ^ m * f y * ((Q y - Q z) / deriv Q y)) (𝓝[≠] z) (𝓝 0) := by
      have h2 : Tendsto (fun y => (Q y - Q z) ^ m * f y) (𝓝[≠] z) (𝓝 ((Q z - Q z) ^ m * f z)) :=
        (((hQ.continuousAt.sub continuousAt_const).pow m).mul hf.continuousAt).tendsto.mono_left nhdsWithin_le_nhds
      simpa using h2.mul hlim
    have h3 : Tendsto (fun y => G (Q y)) (𝓝[≠] z) (𝓝 (G (Q z))) :=
      (hG.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).comp hQt
    refine hG0 (tendsto_nhds_unique (h3.congr' ?_) h1)
    filter_upwards [hQt.eventually hGev, h, hd, hne] with y h4 h5 h6 h7
    have h8 : Q y - Q z ≠ 0 := sub_ne_zero.2 h7
    rw [h4, smul_eq_mul, zpow_neg, ← Nat.cast_succ, zpow_natCast, Nat.succ_eq_add_one] at h5
    rw [← h5, pow_succ]
    have h9 : (Q y - Q z) ^ m ≠ 0 := pow_ne_zero _ h8
    rw [mul_inv]
    calc G (Q y) = ((Q y - Q z) ^ m * ((Q y - Q z) ^ m)⁻¹) * ((Q y - Q z) * (Q y - Q z)⁻¹) * (deriv Q y * (deriv Q y)⁻¹) * G (Q y) := by
          rw [mul_inv_cancel₀ h9, mul_inv_cancel₀ h8, mul_inv_cancel₀ h6]; ring
      _ = _ := by rw [div_eq_mul_inv]; ring
  refine ⟨toMeromorphicNFAt g (Q z), ?_, hg.eq_nhdsNE_toMeromorphicNFAt, ?_⟩
  · refine (meromorphicNFAt_toMeromorphicNFAt).meromorphicOrderAt_nonneg_iff_analyticAt.1 ?_
    rwa [← meromorphicOrderAt_congr hg.eq_nhdsNE_toMeromorphicNFAt]
  · have ha : AnalyticAt ℂ (toMeromorphicNFAt g (Q z)) (Q z) := by
      refine (meromorphicNFAt_toMeromorphicNFAt).meromorphicOrderAt_nonneg_iff_analyticAt.1 ?_
      rwa [← meromorphicOrderAt_congr hg.eq_nhdsNE_toMeromorphicNFAt]
    refine ((ha.comp hQ).mul hQ.deriv).frequently_eq_iff_eventually_eq hf |>.1 (Eventually.frequently ?_)
    filter_upwards [hQt.eventually hg.eq_nhdsNE_toMeromorphicNFAt, h] with y h1 h2
    rw [← h2, h1]; rfl

end RiemannSurfaceQuotient

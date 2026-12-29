import QOU.Transcendental.MathlibExt.QAlien.Morphism.MeroDeg

/-!
# Morphisms respect the filtration by the slopes: `raising_eq_zero`

A step of `Morphism`.

Archimedean step: T1 raising_eq_zero
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- A part which raises the slope by `j ≥ 1` vanishes: it would satisfy
`g(q z) G_A = z^j G_B g(z)`, and there is no such meromorphic `g ≠ 0` at `0`. -/
theorem raising_eq_zero {q : ℂ} (hq : 1 < ‖q‖) {j : ℕ} (hj : j ≠ 0) {g : ℂ → A.E →L[ℂ] B.E}
    (hg : MeromorphicAt g 0)
    (he : ∀ z, z ≠ 0 → (g (q * z)).comp A.G.1 = z ^ j • B.G.1.comp (g z)) {z : ℂ} (hz : z ≠ 0) :
    g z = 0 := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  have hinv : ∀ X : A.E →L[ℂ] B.E, X.comp A.G.1 = 0 → X = 0 := fun X hX => by
    ext x
    have h := DFunLike.congr_fun hX ((A.G⁻¹ : (A.E →L[ℂ] A.E)ˣ).1 x)
    have h2 : A.G.1 ((A.G⁻¹ : (A.E →L[ℂ] A.E)ˣ).1 x) = x := DFunLike.congr_fun A.G.mul_inv x
    rwa [ContinuousLinearMap.comp_apply, h2] at h
  have hnear : ∀ᶠ z in 𝓝[≠] (0 : ℂ), g z = 0 := by
    by_contra hcon
    have hord : meromorphicOrderAt g 0 ≠ ⊤ := fun h => hcon (meromorphicOrderAt_eq_top_iff.1 h)
    obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 hord
    obtain ⟨h, hh, hh0, hhe⟩ := (meromorphicOrderAt_eq_int_iff hg).1 hn.symm
    have hscale : Tendsto (fun z : ℂ => q * z) (𝓝[≠] 0) (𝓝[≠] 0) :=
      tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
        (((continuous_const.mul continuous_id).tendsto' 0 0 (mul_zero q)).mono_left
          nhdsWithin_le_nhds)
        (eventually_mem_nhdsWithin.mono fun z hz => mul_ne_zero hq0 hz)
    have h1 : ∀ᶠ z in 𝓝[≠] (0 : ℂ), q ^ n • (h (q * z)).comp A.G.1 =
        z ^ j • B.G.1.comp (h z) := by
      filter_upwards [hhe, hscale.eventually hhe, self_mem_nhdsWithin] with z e1 e2 hz
      have h3 := he z hz
      rw [sub_zero] at e1 e2
      rw [e1, e2, mul_zpow, ContinuousLinearMap.smul_comp, ContinuousLinearMap.comp_smul,
        mul_comm, mul_smul, smul_comm (z ^ j)] at h3
      exact smul_right_injective _ (zpow_ne_zero n hz) h3
    have l1 : Tendsto (fun z => q ^ n • (h (q * z)).comp A.G.1) (𝓝[≠] 0)
        (𝓝 (q ^ n • (h 0).comp A.G.1)) := by
      refine Tendsto.const_smul (((ContinuousLinearMap.compL ℂ A.E A.E B.E).flip
        A.G.1).continuous.tendsto _ |>.comp ?_) _
      exact hh.continuousAt.tendsto.comp (hscale.mono_right nhdsWithin_le_nhds)
    have l2 : Tendsto (fun z => z ^ j • B.G.1.comp (h z)) (𝓝[≠] 0) (𝓝 0) := by
      have h4 : ContinuousAt (fun z => z ^ j • B.G.1.comp (h z)) 0 :=
        (continuousAt_id.pow j).smul (((ContinuousLinearMap.compL ℂ A.E B.E B.E)
          B.G.1).continuous.continuousAt.comp hh.continuousAt)
      have h5 := h4.tendsto
      rw [zero_pow hj, zero_smul] at h5
      exact h5.mono_left nhdsWithin_le_nhds
    have h6 := tendsto_nhds_unique (l1.congr' h1) l2
    exact hh0 (hinv _ ((smul_eq_zero.1 h6).resolve_left (zpow_ne_zero n hq0)))
  -- a point is moved near `0` by a power of `q⁻¹`
  have hstep : ∀ z, z ≠ 0 → g z = 0 → g (q * z) = 0 := fun z hz h => hinv _ (by
    rw [he z hz, h, ContinuousLinearMap.comp_zero, smul_zero])
  have hpow : ∀ k : ℕ, ∀ z, z ≠ 0 → g ((q⁻¹) ^ k * z) = 0 → g z = 0 := fun k => by
    induction k with
    | zero => intro z _ h; simpa using h
    | succ k ih =>
      intro z hz h
      refine ih z hz ?_
      have h1 := hstep _ (mul_ne_zero (pow_ne_zero (k + 1) (inv_ne_zero hq0)) hz) h
      rwa [pow_succ', ← mul_assoc, mul_inv_cancel_left₀ hq0] at h1
  have hlim : Tendsto (fun k : ℕ => (q⁻¹) ^ k * z) atTop (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_
      (.of_forall fun k => mul_ne_zero (pow_ne_zero k (inv_ne_zero hq0)) hz)
    have h1 := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one (x := q⁻¹) (by
      rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hq)).mul_const z
    rwa [zero_mul] at h1
  obtain ⟨k, hk⟩ := (hlim.eventually hnear).exists
  exact hpow k z hz hk

end QModule

end MathlibExt.QAlien

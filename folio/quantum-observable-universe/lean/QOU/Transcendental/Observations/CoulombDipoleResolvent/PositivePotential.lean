import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
# The Coulomb dipole resolvent: `unique_of_pos`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 unique_of_pos
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- If `u″ = V u` with `V > 0` and `u` vanishes at `0` and at `∞`, then `u = 0`. -/
theorem unique_of_pos {V u u' : ℝ → ℝ} (hV : ∀ x, 0 < x → 0 < V x)
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x) (h2 : ∀ x, 0 < x → HasDerivAt u' (V x * u x) x)
    (h0 : Tendsto u (𝓝[>] 0) (𝓝 0)) (hi : Tendsto u atTop (𝓝 0)) :
    ∀ x, 0 < x → u x = 0 := by
  have key : ∀ (u u' : ℝ → ℝ), (∀ x, 0 < x → HasDerivAt u (u' x) x) →
      (∀ x, 0 < x → HasDerivAt u' (V x * u x) x) → Tendsto u (𝓝[>] 0) (𝓝 0) →
      Tendsto u atTop (𝓝 0) → ∀ x, 0 < x → u x ≤ 0 := by
    intro u u' h1 h2 h0 hi x hx
    by_contra hc
    push_neg at hc
    obtain ⟨a, ha0, ha⟩ : ∃ a, 0 < a ∧ a < x ∧ ∀ y, 0 < y → y ≤ a → u y < u x := by
      have := (h0.eventually (gt_mem_nhds hc))
      rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at this
      obtain ⟨δ, hδ, h⟩ := this
      refine ⟨min (δ / 2) (x / 2), by positivity, by
        have := min_le_right (δ / 2) (x / 2); linarith, fun y hy hy' => h ?_ hy⟩
      rw [Real.dist_eq, sub_zero, abs_of_pos hy]
      have := min_le_left (δ / 2) (x / 2); linarith
    obtain ⟨b, hb⟩ := (hi.eventually (gt_mem_nhds hc)).exists_forall_of_atTop
    set c := max b (x + 1)
    have hac : a ≤ c := by have := le_max_right b (x + 1); linarith [ha.1]
    have hcont : ContinuousOn u (Icc a c) := fun y hy =>
      (h1 y (by linarith [hy.1])).continuousAt.continuousWithinAt
    obtain ⟨m, hm, hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 hac) hcont
    have hxm : u x ≤ u m := hmax ⟨ha.1.le, by have := le_max_right b (x + 1); linarith⟩
    have ham : a < m := by
      rcases hm.1.lt_or_eq with h | h
      · exact h
      · have := ha.2 a ha0 le_rfl; rw [h] at this; linarith
    have hmc : m < c := by
      rcases hm.2.lt_or_eq with h | h
      · exact h
      · have := hb c (le_max_left _ _); rw [← h] at this; linarith
    have hm0 : 0 < m := by linarith
    have hloc : IsLocalMax u m := hmax.isLocalMax (Icc_mem_nhds ham hmc)
    have hd0 : u' m = 0 := hloc.hasDerivAt_eq_zero (h1 m hm0)
    -- u' is positive just right of m, so u increases: contradiction
    have hpos : 0 < V m * u m := mul_pos (hV m hm0) (by linarith)
    have hslope := (hasDerivAt_iff_tendsto_slope.1 (h2 m hm0)).eventually (lt_mem_nhds hpos)
    rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hslope
    obtain ⟨δ, hδ, hs⟩ := hslope
    set e := min (m + δ / 2) c
    have hme : m < e := lt_min (by linarith) hmc
    have hup : ∀ y, m < y → y < e → 0 < u' y := by
      intro y hy hye
      have hye' : y < m + δ / 2 := hye.trans_le (min_le_left _ _)
      have := hs (y := y) (by rw [Real.dist_eq, abs_of_pos (by linarith)]; linarith) hy.ne'
      rw [slope_def_field, hd0, sub_zero] at this
      exact (div_pos_iff_of_pos_right (by linarith)).1 this
    have hmono : StrictMonoOn u (Icc m e) := by
      refine strictMonoOn_of_deriv_pos (convex_Icc m e)
        (fun y hy => (h1 y (by linarith [hy.1])).continuousAt.continuousWithinAt) fun y hy => ?_
      rw [interior_Icc] at hy
      rw [(h1 y (by linarith [hy.1])).deriv]
      exact hup y hy.1 hy.2
    have := hmono ⟨le_rfl, hme.le⟩ ⟨hme.le, le_rfl⟩ hme
    have hle : u e ≤ u m := hmax ⟨by linarith, min_le_right _ _⟩
    linarith
  intro x hx
  refine le_antisymm (key u u' h1 h2 h0 hi x hx) ?_
  have := key (fun x => -u x) (fun x => -u' x) (fun y hy => (h1 y hy).neg)
    (fun y hy => by convert (h2 y hy).neg using 1; ring) (by simpa using h0.neg) (by simpa using hi.neg) x hx
  linarith

end QOU.Observations.CoulombDipoleResolvent

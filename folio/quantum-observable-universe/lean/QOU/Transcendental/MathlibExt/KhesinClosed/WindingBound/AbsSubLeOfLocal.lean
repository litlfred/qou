import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.FlatPeriod

/-!
# A bound for the winding number: `abs_sub_le_of_local`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 abs_sub_le_of_local
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

/-- A function whose variation is locally bounded by the integral of `g`. -/
lemma abs_sub_le_of_local {h g : ℝ → ℝ} (hh : ContinuousOn h (Icc 0 1))
    (hg : IntervalIntegrable g volume 0 1) (hg0 : ∀ s, 0 ≤ g s)
    (hloc : ∀ s ∈ Icc (0 : ℝ) 1, ∀ᶠ t in 𝓝[Icc 0 1] s, |h t - h s| ≤ |∫ u in s..t, g u|) :
    |h 1 - h 0| ≤ ∫ u in (0 : ℝ)..1, g u := by
  have hgi : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, IntervalIntegrable g volume s t :=
    fun s hs t ht => hg.mono_set (by
      rw [uIcc_of_le zero_le_one]
      exact ordConnected_Icc.uIcc_subset hs ht)
  have hG : ContinuousOn (fun t => ∫ u in (0 : ℝ)..t, g u) (Icc 0 1) := by
    have := intervalIntegral.continuousOn_primitive_interval (a := 0) (b := 1) (μ := volume)
      (f := g) (by
        rw [uIcc_of_le zero_le_one, integrableOn_Icc_iff_integrableOn_Ioc]
        exact (intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).1 hg)
    rwa [uIcc_of_le zero_le_one] at this
  let S : Set ℝ := {t | |h t - h 0| ≤ ∫ u in (0 : ℝ)..t, g u}
  have hcl : IsClosed (S ∩ Icc 0 1) := by
    have h0 : ContinuousOn (fun t => (|h t - h 0|, ∫ u in (0 : ℝ)..t, g u)) (Icc 0 1) :=
      ((hh.sub continuousOn_const).abs).prodMk hG
    have h1 := h0.preimage_isClosed_of_isClosed
      isClosed_Icc (t := {p : ℝ × ℝ | p.1 ≤ p.2}) (isClosed_le continuous_fst continuous_snd)
    rwa [inter_comm] at h1
  have key := hcl.Icc_subset_of_forall_exists_gt (a := 0) (b := 1) (by simp [S]) ?_
  · exact key ⟨zero_le_one, le_rfl⟩
  rintro s ⟨hsS, hs⟩ y hy
  have hs' : s ∈ Icc (0 : ℝ) 1 := ⟨hs.1, hs.2.le⟩
  have h1 : Ioc s (min y 1) ∈ 𝓝[>] s :=
    Ioc_mem_nhdsGT (lt_min hy hs.2)
  have h2 : ∀ᶠ t in 𝓝[>] s, t ∈ Icc (0 : ℝ) 1 → |h t - h s| ≤ |∫ u in s..t, g u| :=
    nhdsWithin_le_nhds (eventually_nhdsWithin_iff.1 (hloc s hs'))
  obtain ⟨t, ht, ht'⟩ := ((eventually_mem_set.2 h1).and h2).exists
  have htI : t ∈ Icc (0 : ℝ) 1 := ⟨hs.1.trans ht.1.le, ht.2.trans (min_le_right _ _)⟩
  refine ⟨t, ?_, ht.1, ht.2.trans (min_le_left _ _)⟩
  have h3 := ht' htI
  rw [abs_of_nonneg (intervalIntegral.integral_nonneg ht.1.le fun u _ => hg0 u)] at h3
  change |h t - h 0| ≤ ∫ u in (0 : ℝ)..t, g u
  rw [← intervalIntegral.integral_add_adjacent_intervals (hgi 0 ⟨le_rfl, zero_le_one⟩ s hs')
    (hgi s hs' t htI)]
  have h4 : |h s - h 0| ≤ ∫ u in (0 : ℝ)..s, g u := hsS
  have h5 := abs_add_le (h t - h s) (h s - h 0)
  rw [sub_add_sub_cancel] at h5
  linarith

end MathlibExt.KhesinClosed

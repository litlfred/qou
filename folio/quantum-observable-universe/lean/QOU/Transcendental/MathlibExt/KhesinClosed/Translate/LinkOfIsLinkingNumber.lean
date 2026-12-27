import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.MdiffPl

/-!
# The two ways to write the linking number: `link_of_isLinkingNumber`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 link_of_isLinkingNumber
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

/-- The points and times in the two ways. -/
def plt {L : ℝ} (hL : 0 < L) : ℂ × ℝ ≃ KhesinCorrected.E2 × ℝ :=
  pl.toEquiv.prodCongr (Equiv.mulLeft₀ L hL.ne')

/-- From discs of the plane to discs of `ℂ`. -/
theorem link_of_isLinkingNumber [IsManifold I ∞ M] {a b : ℝ → M} {L L' : ℝ} (hL : 0 < L)
    (hL' : 0 < L')
    (ha : IsLoop I fun s => a (L * s)) (hb : IsLoop I fun s => b (L' * s)) {n : ℤ} :
    IsLinkingNumber μ a L b L' n → Link μ (fun s => a (L * s)) (fun s => b (L' * s)) n := by
  have hb01 : b (L' * 1) = b (L' * 0) := hb.closed
  rintro ⟨h0, F, hc, hs, hsp, Z, hZ, hZ', rfl⟩
  have h0' := (apart_iff hL hL').1 h0
  have hsp' : ∀ s ∈ Icc (0 : ℝ) 1, F (pl (ring 0 1 s)) = a (L * s) := fun s hs => by
    rw [pl_ring, ← hsp _ (ml_mem hL hs), mul_div_cancel_left₀ _ hL.ne']
  let X : Finset (ℂ × ℝ) := Z.map (plt hL').symm.toEmbedding
  have hX : ∀ w t, (w, t) ∈ X ↔ (pl w, L' * t) ∈ Z := fun w t => by
    simp only [X, Finset.mem_map_equiv, Equiv.symm_symm]; rfl
  have hin : ∀ p ∈ X, p.1 ∈ Metric.ball (0 : ℂ) 1 ∧ p.2 ∈ Ioo 0 (1 : ℝ) ∧
      b (L' * p.2) = F (pl p.1) := fun p hp => by
    have h1 := (hX p.1 p.2).1 hp
    obtain ⟨h2, h3, h4⟩ := (hZ _).1 h1
    have h5 := (hZ' _ h1).1
    refine ⟨pl_mem_ball.1 h2, ⟨?_, ?_⟩, h4⟩
    · exact lt_of_le_of_ne (nonneg_of_mul_nonneg_right h3.1 hL') fun h => h5 (by simp [← h])
    · exact (mul_lt_iff_lt_one_right hL').1 h3.2
  have hsg : ∀ (w : ℂ) (t : ℝ) (hw : w ∈ Metric.ball (0 : ℂ) 1) (h : b (L' * t) = F (pl w)),
      crossSign μ F b (pl w) (L' * t) h = edgeSign μ (fun w => F (pl w)) (fun s => b (L' * s)) w
          t :=
    fun w t hw h => crossSign_eq hL' (mdiff_pl hs hw) h
  refine ⟨h0', fun w => F (pl w), X, ⟨?_, ?_, ?_⟩, hsp', ⟨fun w hw t ht => ?_, fun p hp =>
    ⟨(hin p hp).1, (hin p hp).2.1⟩, fun p hp => ?_, fun p hp => ?_⟩, ?_⟩
  · exact hc.comp pl.continuous.continuousOn fun w hw => pl_mem_closedBall.2 hw
  · exact hs.comp pl.contDiff.contMDiff.contMDiffOn fun w hw => pl_mem_ball.2 hw
  · obtain ⟨C, hC, h1⟩ := exists_countable_mdiff ha.piecewise
    refine ⟨C ∪ {0, 1}, hC.union ((countable_singleton 1).insert 0), fun s hs' => ?_⟩
    have h2 := hs'.2
    simp only [mem_union, mem_insert_iff, mem_singleton_iff, not_or] at h2
    refine (h1 s ⟨hs'.1, h2.1⟩).congr_of_eventuallyEq ?_
    filter_upwards [Icc_mem_nhds (lt_of_le_of_ne hs'.1.1 (Ne.symm h2.2.1))
      (lt_of_le_of_ne hs'.1.2 h2.2.2)] with r hr using hsp' r hr
  · rw [hX, hZ]
    refine ⟨fun h1 => ?_, fun h1 => h1.2.2.symm⟩
    beta_reduce at h1
    have h2 : w ∈ Metric.ball (0 : ℂ) 1 := by
      rw [mem_ball_zero_iff]
      refine lt_of_le_of_ne (mem_closedBall_zero_iff.1 hw) fun h3 => ?_
      obtain ⟨s, hs', rfl⟩ := exists_ring h3
      exact h0' s hs' t ht ((hsp' s hs').symm.trans h1)
    refine ⟨pl_mem_ball.2 h2, ⟨mul_nonneg hL'.le ht.1, ?_⟩, h1.symm⟩
    refine (mul_lt_iff_lt_one_right hL').2 (lt_of_le_of_ne ht.2 ?_)
    rintro rfl
    have h3 : (pl w, L' * 0) ∈ Z := (hZ _).2 ⟨pl_mem_ball.2 h2, by simpa using hL',
      hb01.symm.trans h1.symm⟩
    exact (hZ' _ h3).1 (mul_zero _)
  · have h1 : MDifferentiableAt 𝓘(ℝ, ℝ) I b (L' * p.2) := (hZ' _ ((hX p.1 p.2).1 hp)).2.1
    have h2 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => L' * s) p.2 :=
      mdifferentiableAt_iff_differentiableAt.2 (by fun_prop)
    exact h1.comp p.2 h2
  · obtain ⟨h1, h2, h3⟩ := hin p hp
    rw [← hsg p.1 p.2 h1 h3]
    exact (hZ' _ ((hX p.1 p.2).1 hp)).2.2 h3
  · have h1 : ∀ q : Z, (crossSign μ F b q.1.1 q.1.2 ((hZ q.1).1 q.2).2.2 : ℤ) =
        (edgeSign μ (fun w => F (pl w)) (fun s => b (L' * s)) ((plt hL').symm q.1).1
          ((plt hL').symm q.1).2 : ℤ) := fun q => by
      have h2 : ∀ (r : KhesinCorrected.E2 × ℝ) (_ : r = q.1) (h : b r.2 = F r.1),
          crossSign μ F b q.1.1 q.1.2 ((hZ q.1).1 q.2).2.2 = crossSign μ F b r.1 r.2 h := by
        rintro r rfl h; rfl
      have h3 := (plt hL').apply_symm_apply q.1
      have h4 := hin _ (Finset.mem_map_of_mem (plt hL').symm.toEmbedding q.2)
      rw [h2 _ h3 h4.2.2]
      exact congrArg _ (hsg _ _ h4.1 h4.2.2)
    rw [Finset.sum_congr rfl fun q _ => h1 q, Finset.sum_coe_sort Z fun q =>
      (edgeSign μ (fun w => F (pl w)) (fun s => b (L' * s)) ((plt hL').symm q).1
          ((plt hL').symm q).2 : ℤ), mSum, Finset.sum_map]
    rfl

end

end MathlibExt.KhesinClosed

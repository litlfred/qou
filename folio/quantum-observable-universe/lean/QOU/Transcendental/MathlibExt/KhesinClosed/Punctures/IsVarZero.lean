import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.ExistsSmall

/-!
# The winding number on a disc with finitely many punctures: `isVar_zero`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 isVar_zero
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- If a map does not wind around its punctures, it does not wind along the unit circle. -/
lemma isVar_zero (Z : Finset ℂ) : ∀ g : ℂ → Circle,
    ContinuousOn g (Metric.closedBall 0 1 \ (Z : Set ℂ)) → (∀ z ∈ Z, z ∈ Metric.ball (0 : ℂ) 1) →
    (∀ z ∈ Z, ∀ᶠ r : ℝ in 𝓝[>] 0, IsVar (fun s => g (ring z r s)) 0 1 0) →
    IsVar (fun s => g (ring 0 1 s)) 0 1 0 := by
  induction Z using Finset.induction_on with
  | empty =>
    intro g hg _ _
    exact isVar_disc zero_le_one (by simpa using hg)
  | insert z Z hzZ ih =>
    intro g hg hZ h0
    obtain ⟨r, ⟨hr, hb, hrZ⟩, hr0⟩ := ((exists_small (hZ z (Finset.mem_insert_self z Z)) hzZ).and
      (h0 z (Finset.mem_insert_self z Z))).exists
    obtain ⟨g', h1, h2⟩ := exists_fill hr hg hb (fun w hw hwZ => by
      rcases Finset.mem_insert.1 (Finset.mem_coe.1 hwZ) with h | h
      · exact h
      · exact absurd h (hrZ w hw)) hr0
    have h3 : ((insert z Z : Finset ℂ) : Set ℂ) \ {z} = Z := by
      rw [Finset.coe_insert, insert_diff_of_mem _ (mem_singleton z)]
      exact diff_singleton_eq_self hzZ
    rw [h3] at h1
    refine (ih g' h1 (fun w hw => hZ w (Finset.mem_insert_of_mem hw)) fun w hw => ?_).congr
      fun s _ => (h2 _ ?_).symm
    · have h4 : r < ‖w - z‖ := by
        by_contra h
        exact hrZ w (by rw [Metric.mem_closedBall, dist_eq_norm]; exact not_lt.1 h) hw
      filter_upwards [h0 w (Finset.mem_insert_of_mem hw), Ioo_mem_nhdsGT (sub_pos.2 h4)] with ρ h5
          h6
      refine h5.congr fun s _ => h2 _ ?_
      have h7 := norm_ring_sub (z := w) h6.1.le s
      have h8 := norm_sub_norm_le (w - z) (w - ring w ρ s)
      rw [sub_sub_sub_cancel_left, norm_sub_rev w (ring w ρ s), h7] at h8
      linarith [h6.2]
    · by_contra h
      have h9 := hb (show ring 0 1 s ∈ Metric.closedBall z r by
        rw [Metric.mem_closedBall, dist_eq_norm]; exact (not_le.1 h).le)
      have h10 := norm_ring_sub (z := 0) zero_le_one s
      rw [mem_ball_zero_iff] at h9
      rw [sub_zero] at h10
      linarith

end MathlibExt.KhesinClosed

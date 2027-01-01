import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable.ContOnDist

/-!
# The linking number is a measurable function of the loops: `exists_dist_le`

One step towards `measurableSet_link`; see `LinkMeasurable.lean`.

Archimedean step: T1 exists_dist_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]

lemma exists_dist_le {a b : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (hb : ContinuousOn b (Icc 0 1))
    (h : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ b t) :
    ∃ n : ℕ, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, 1 / ((n : ℝ) + 1) ≤ dist (a s) (b t) := by
  have hc : ContinuousOn (fun p : ℝ × ℝ => dist (a p.1) (b p.2)) (Icc 0 1 ×ˢ Icc 0 1) :=
    contOn_dist (ha.comp (f := Prod.fst) continuousOn_fst fun p hp => hp.1)
      (hb.comp (f := Prod.snd) continuousOn_snd fun p hp => hp.2)
  obtain ⟨p, hp, h1⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMinOn
    ⟨(0, 0), ⟨le_rfl, zero_le_one⟩, ⟨le_rfl, zero_le_one⟩⟩ hc
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 (h _ hp.1 _ hp.2))
  exact ⟨n, fun s hs t ht => hn.le.trans (h1 (show (s, t) ∈ _ from ⟨hs, ht⟩))⟩

end MathlibExt.KhesinClosed

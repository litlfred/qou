import QOU.Transcendental.MathlibExt.PathGeneration.UnitIntervalSeg

/-!
# PathGeneration: `unitInterval.seg_mem`

* `unitInterval.seg_mem`
-/

open unitInterval Topology

universe u

theorem unitInterval.seg_mem {a b : I} (h : a ≤ b) (t : I) : seg a b t ∈ Set.Icc a b := by
  have ht := t.2.1; have ht' := t.2.2
  have h' : (a : ℝ) ≤ b := h
  constructor
  · change (a : ℝ) ≤ (1 - (t : ℝ)) * a + t * b; nlinarith
  · change (1 - (t : ℝ)) * a + t * b ≤ (b : ℝ); nlinarith

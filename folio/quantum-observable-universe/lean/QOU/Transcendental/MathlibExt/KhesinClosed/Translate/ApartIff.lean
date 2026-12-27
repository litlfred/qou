import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.MlMem

/-!
# The two ways to write the linking number: `apart_iff`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 apart_iff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

omit [MetricSpace M] [ChartedSpace H M] in
lemma apart_iff {a b : ℝ → M} {L L' : ℝ} (hL : 0 < L) (hL' : 0 < L') :
    (∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 L', a s ≠ b t) ↔
      Apart (fun s => a (L * s)) fun s => b (L' * s) := by
  refine ⟨fun h s hs t ht => h _ (ml_mem hL hs) _ (ml_mem hL' ht), fun h s hs t ht => ?_⟩
  have h1 := h _ (dv_mem hL hs).1 _ (dv_mem hL' ht).1
  beta_reduce at h1
  rwa [(dv_mem hL hs).2, (dv_mem hL' ht).2] at h1

end

end MathlibExt.KhesinClosed

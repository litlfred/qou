import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.IsLoopQloop

/-!
# The linking number of a loop with a closed orbit: `jn_parts`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 jn_parts
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [MeasurableSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M} (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

omit [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] in
/-- The parts of joined curves. -/
lemma jn_parts {e e' : ℝ → M} {S : Set M} (he : e 1 = e' 0)
    (h : ∀ s ∈ Icc (0 : ℝ) 1, jn e e' s ∈ S) :
    (∀ s ∈ Icc (0 : ℝ) 1, e s ∈ S) ∧ ∀ s ∈ Icc (0 : ℝ) 1, e' s ∈ S := by
  constructor
  · intro t ht
    have := h (t / 2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rwa [jn_left _ _ (by linarith [ht.2]), mul_div_cancel₀ _ (two_ne_zero)] at this
  · intro t ht
    have := h ((t + 1) / 2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rwa [jn_right he (by linarith [ht.1]), mul_div_cancel₀ _ (two_ne_zero), add_sub_cancel_right]
      at this

end

end MathlibExt.KhesinClosed

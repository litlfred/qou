import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop.DomConstMul

/-!
# The mean linking number of a family of loops with a fixed loop: `Dom.sum`

One step towards `link_fixed`; see `FixedLoop.lean`.

Archimedean step: T2 Dom.sum
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section dom

variable {X : Type*} [MeasurableSpace X] {ν : Measure X} {P Q : Type*}

lemma Dom.sum {ι : Type*} (T : Finset ι) {F : ι → P → Q → X × X → ℝ≥0∞} (h : ∀ i, Dom ν (F i)) :
    Dom ν fun p q z => ∑ i ∈ T, F i p q z := by
  choose C hC h1 using h
  refine ⟨∑ i ∈ T, C i, ENNReal.sum_ne_top.2 fun i _ => hC i, fun p q =>
    ⟨Finset.measurable_sum _ fun i _ => (h1 i p q).1, ?_⟩⟩
  rw [lintegral_finset_sum _ fun i _ => (h1 i p q).1]
  exact Finset.sum_le_sum fun i _ => (h1 i p q).2

end dom

end

end MathlibExt.KhesinClosed

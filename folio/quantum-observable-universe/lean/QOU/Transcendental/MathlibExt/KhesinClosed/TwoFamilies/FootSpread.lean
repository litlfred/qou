import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies.MeasurableFoot

/-!
# The mean linking number of two families of loops: `foot_spread`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 foot_spread
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {Q : Type*}
  {m : M}

section foot

variable {b : Q → M → ℝ → M} {t : ℝ} {x p : M} {δ : ℝ}

omit [ChartedSpace H M] in
lemma foot_spread {U : Set M} {c : ℝ≥0∞} (h : ∀ q, ∀ A, MeasurableSet A → A ⊆ U →
    ν {y | b q y t ∈ A} ≤ c * ν A) (q : Q) (A : Set M) (hA : MeasurableSet A) (hAU : A ⊆ U)
    (hpA : p ∉ A) : ν {y | foot b t x δ p q y ∈ A} ≤ c * ν A := by
  refine (measure_mono fun y hy => ?_).trans (h q A hA hAU)
  have hy' : foot b t x δ p q y ∈ A := hy
  unfold foot at hy'
  split_ifs at hy' with h1
  · exact hy'
  · exact absurd hy' hpA

end foot

end

end MathlibExt.KhesinClosed

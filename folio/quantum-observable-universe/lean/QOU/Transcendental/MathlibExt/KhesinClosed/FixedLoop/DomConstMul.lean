import QOU.Transcendental.MathlibExt.KhesinClosed.CellBound

/-!
# The mean linking number of a family of loops with a fixed loop: `Dom.const_mul`

One step towards `link_fixed`; see `FixedLoop.lean`.

Archimedean step: T2 Dom.const_mul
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

/-- The functions `F p q` on the pairs of points have uniformly bounded integrals. -/
def Dom (ν : Measure X) (F : P → Q → X × X → ℝ≥0∞) : Prop :=
  ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p q, Measurable (F p q) ∧ ∫⁻ z, F p q z ∂(ν.prod ν) ≤ C

lemma Dom.const_mul {F : P → Q → X × X → ℝ≥0∞} (h : Dom ν F) {c : ℝ≥0∞} (hc : c ≠ ⊤) :
    Dom ν fun p q z => c * F p q z := by
  obtain ⟨C, hC, h1⟩ := h
  refine ⟨c * C, ENNReal.mul_ne_top hc hC, fun p q => ⟨(h1 p q).1.const_mul c, ?_⟩⟩
  rw [lintegral_const_mul _ (h1 p q).1]
  exact mul_le_mul_left' (h1 p q).2 _

end dom

end

end MathlibExt.KhesinClosed

import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop.DomSum

/-!
# The mean linking number of a family of loops with a fixed loop: `Dom.add`

One step towards `link_fixed`; see `FixedLoop.lean`.

Archimedean step: T2 Dom.add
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

lemma Dom.add {F G : P → Q → X × X → ℝ≥0∞} (h : Dom ν F) (h' : Dom ν G) :
    Dom ν fun p q z => F p q z + G p q z := by
  obtain ⟨C, hC, h1⟩ := h
  obtain ⟨D, hD, h2⟩ := h'
  refine ⟨C + D, ENNReal.add_ne_top.2 ⟨hC, hD⟩, fun p q => ⟨(h1 p q).1.add (h2 p q).1, ?_⟩⟩
  rw [lintegral_add_left (h1 p q).1]
  exact add_le_add (h1 p q).2 (h2 p q).2

end dom

end

end MathlibExt.KhesinClosed

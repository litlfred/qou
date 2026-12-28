import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLegs

/-!
# The loops of an orbit that is closed by a shortest geodesic: `turnJ_homog`

One step towards `mix_err`; see `MixedLoops.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

lemma turnJ_homog (E v : R3) (c : ℝ) : turnJ E (c • v) = ENNReal.ofReal |c| * turnJ E v := by
  rcases le_total 0 c with h | h
  · rw [turnJ_smul h, abs_of_nonneg h]
  · have h1 : turnJ E (c • v) = turnJ E ((-c) • v) := by
      unfold turnJ
      rw [neg_smul, norm_neg, map_neg, norm_neg]
    rw [h1, turnJ_smul (by linarith), abs_of_nonpos h]

end

end MathlibExt.KhesinClosed

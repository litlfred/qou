import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves.MeasurePreservingLine

/-!
# The absolute Gauss integral of two short, almost straight curves: `lintegral_line`

One step towards `lintegral_two_curves`; see `TwoCurves.lean`.

Archimedean step: T3 lintegral_line
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

/-- The change of the starting time, perhaps with a reversal, in a double integral. -/
lemma lintegral_line {ε : ℝ} (hε : ε = 1 ∨ ε = -1) (t : ℝ) (s : Set ℝ) (f : ℝ → ℝ≥0∞) :
    ∫⁻ r in (fun r => t + ε * r) ⁻¹' s, f (t + ε * r) = ∫⁻ r in s, f r := by
  refine (measurePreserving_line hε t).setLIntegral_comp_preimage_emb
    (Continuous.measurableEmbedding (by fun_prop) fun x y h => ?_) f s
  rcases hε with rfl | rfl <;> simpa using h

end MathlibExt.KhesinClosed

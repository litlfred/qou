import QOU.Transcendental.MathlibExt.BorelResummation.BorelTransformConvergesOfGevrey1

/-!
# `BorelResummation`, step 10 of 11: `borelTransformValue_eq_tsum`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 borelTransformValue_eq_tsum
-/

namespace Borel

open scoped Nat
open Filter

/-- Under summability, the class-chosen Borel value IS the sum of the
    Borel-transformed series. -/
theorem borelTransformValue_eq_tsum (a : ℕ → ℝ) (z : ℝ)
    [BorelTransformConverges a z]
    (hs : Summable (fun n => borelCoeff a n * z ^ n)) :
    borelTransformValue a z = ∑' n, borelCoeff a n * z ^ n :=
  tendsto_nhds_unique (borelTransform_tendsto a z)
    (by simpa only [partialBorel, Function.comp_def] using
      hs.hasSum.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1))

end Borel

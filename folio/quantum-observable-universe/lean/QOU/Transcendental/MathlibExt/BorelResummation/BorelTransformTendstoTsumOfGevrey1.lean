import QOU.Transcendental.MathlibExt.BorelResummation.SummableBorelOfGevrey1

/-!
# `BorelResummation`, step 8 of 11: `borelTransform_tendsto_tsum_of_gevrey1`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 borelTransform_tendsto_tsum_of_gevrey1
-/

namespace Borel

open scoped Nat
open Filter

/-- The partial Borel transforms of a Gevrey-1 sequence converge on the disc,
    to the sum of the Borel-transformed series. -/
theorem borelTransform_tendsto_tsum_of_gevrey1 {a : ℕ → ℝ} {C A z : ℝ}
    (h : Gevrey1 a C A) (hA : 0 ≤ A) (hz : A * |z| < 1) :
    Filter.Tendsto (fun N => partialBorel a N z) Filter.atTop
      (nhds (∑' n, borelCoeff a n * z ^ n)) := by
  have hs := summable_borel_of_gevrey1 h hA hz
  have h1 := hs.hasSum.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)
  simpa only [partialBorel] using h1

end Borel

import QOU.Transcendental.MathlibExt.BorelResummation.BorelTransformTendstoTsumOfGevrey1

/-!
# `BorelResummation`, step 9 of 11: `borelTransformConverges_of_gevrey1`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 borelTransformConverges_of_gevrey1
-/

namespace Borel

open scoped Nat
open Filter

/-- **Every Gevrey-1 sequence has a convergent Borel transform on its disc**
    (`A·|z| < 1`) — hypothesis half (i) of Nevanlinna–Sokal, sorry-free, as a
    producer of `BorelTransformConverges` instances. -/
theorem borelTransformConverges_of_gevrey1 {a : ℕ → ℝ} {C A z : ℝ}
    (h : Gevrey1 a C A) (hA : 0 ≤ A) (hz : A * |z| < 1) :
    BorelTransformConverges a z :=
  ⟨⟨_, borelTransform_tendsto_tsum_of_gevrey1 h hA hz⟩⟩

end Borel

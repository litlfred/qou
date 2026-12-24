import QOU.Transcendental.MathlibExt.BorelResummation.SummableAbsBorelOfGevrey1

/-!
# `BorelResummation`, step 7 of 11: `summable_borel_of_gevrey1`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_borel_of_gevrey1
-/

namespace Borel

open scoped Nat
open Filter

/-- Gevrey-1 ⇒ summability of the Borel-transformed series itself. -/
theorem summable_borel_of_gevrey1 {a : ℕ → ℝ} {C A z : ℝ}
    (h : Gevrey1 a C A) (hA : 0 ≤ A) (hz : A * |z| < 1) :
    Summable (fun n => borelCoeff a n * z ^ n) :=
  (summable_abs_borel_of_gevrey1 h hA hz).of_abs

end Borel

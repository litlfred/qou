import QOU.Transcendental.MathlibExt.BorelResummation.BorelTransformValueSmul

/-!
# `BorelResummation`, step 6 of 11: `summable_abs_borel_of_gevrey1`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_abs_borel_of_gevrey1
-/

namespace Borel

open scoped Nat
open Filter

/-- **Gevrey-1 ⇒ absolute summability** of the Borel-transformed series on the
    disc `A·|z| < 1`. -/
theorem summable_abs_borel_of_gevrey1 {a : ℕ → ℝ} {C A z : ℝ}
    (h : Gevrey1 a C A) (hA : 0 ≤ A) (hz : A * |z| < 1) :
    Summable (fun n => |borelCoeff a n * z ^ n|) := by
  have hr : 0 ≤ A * |z| := mul_nonneg hA (abs_nonneg z)
  refine Summable.of_nonneg_of_le (fun n => abs_nonneg _)
    (fun n => abs_borelCoeff_mul_pow_le_of_gevrey1 h z n) ?_
  exact (summable_geometric_of_lt_one hr hz).mul_left C

end Borel

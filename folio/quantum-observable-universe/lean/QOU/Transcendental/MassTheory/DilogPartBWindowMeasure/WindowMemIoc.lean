import QOU.Transcendental.MassTheory.DilogPartBBorelCantelli
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# `DilogPartBWindowMeasure`, step 1 of 4: `window_mem_Ioc`

Split from `QOU.Transcendental.MassTheory.DilogPartBWindowMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWindowMeasure.lean`.

Archimedean step: T3 window_mem_Ioc
-/

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed

open Filter Topology Set MeasureTheory

variable {x q ε : ℝ}

/-- **Each window point lands in the explicit interval** `(q^{−(⌊s⌋+ε)}, q^{−⌊s⌋}]`.
    From `⌊s⌋ ≤ s < ⌊s⌋+ε` (the resonance condition) and `s·log q = log(1/x) = −log x`:
    `x ≤ q^{−⌊s⌋}` and `x > q^{−(⌊s⌋+ε)}`. -/
theorem window_mem_Ioc (hx0 : 0 < x) (hx1 : x < 1) (hq1 : 1 < q)
    (hε : brS x q - (Nat.floor (brS x q) : ℝ) < ε) :
    x ∈ Set.Ioc (q ^ (-((Nat.floor (brS x q) : ℝ) + ε))) (q ^ (-(Nat.floor (brS x q) : ℝ))) := by
  have hqpos : (0 : ℝ) < q := by linarith
  have hlogq : 0 < Real.log q := Real.log_pos hq1
  have hs0 : 0 ≤ brS x q := brS_nonneg hx0 hx1 hq1
  have hns : ((Nat.floor (brS x q) : ℝ)) ≤ brS x q := Nat.floor_le hs0
  have hsn : brS x q < (Nat.floor (brS x q) : ℝ) + ε := by linarith
  have hslogq : brS x q * Real.log q = - Real.log x := by
    unfold brS
    rw [div_mul_cancel₀ _ (ne_of_gt hlogq), one_div, Real.log_inv]
  have hlogx : Real.log x = - (brS x q * Real.log q) := by rw [hslogq]; ring
  refine ⟨?_, ?_⟩
  · -- q^{−(⌊s⌋+ε)} < x
    rw [← Real.log_lt_log_iff (Real.rpow_pos_of_pos hqpos _) hx0, Real.log_rpow hqpos, hlogx]
    nlinarith [hsn, hlogq]
  · -- x ≤ q^{−⌊s⌋}
    rw [← Real.log_le_log_iff hx0 (Real.rpow_pos_of_pos hqpos _), Real.log_rpow hqpos, hlogx]
    nlinarith [hns, hlogq]

end QOU.Archimedean

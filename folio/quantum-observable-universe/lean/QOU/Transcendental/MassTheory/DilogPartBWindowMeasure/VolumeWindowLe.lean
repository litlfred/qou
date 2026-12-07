import QOU.Transcendental.MassTheory.DilogPartBWindowMeasure.WindowSubsetIUnion

/-!
# `DilogPartBWindowMeasure`, step 3 of 4: `volume_window_le`

Split from `QOU.Transcendental.MassTheory.DilogPartBWindowMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWindowMeasure.lean`.

Archimedean step: T2 volume_window_le
-/

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed

open Filter Topology Set MeasureTheory

variable {x q ε : ℝ}
/-- **Measure reduction.**  `volume(W) ≤ Σ' n, (q^{−n} − q^{−(n+ε)})` — the window measure is
    bounded by the total length of the covering intervals (monotonicity + countable
    subadditivity + `volume(Ioc a b) = b − a`).  The remaining geometric evaluation
    `Σ' n, q^{−n}(1−q^{−ε}) = (1−q^{−ε})·q/(q−1)` is bean `qou-a0li`. -/
theorem volume_window_le (hq1 : 1 < q) (ε : ℝ) :
    volume {x : ℝ | x ∈ Set.Ioo (0:ℝ) 1 ∧ brS x q - (Nat.floor (brS x q) : ℝ) < ε}
      ≤ ∑' n : ℕ, ENNReal.ofReal (q ^ (-(n : ℝ)) - q ^ (-((n : ℝ) + ε))) := by
  apply le_trans (measure_mono (window_subset_iUnion hq1 ε))
  apply le_trans (measure_iUnion_le _)
  apply le_of_eq
  apply tsum_congr
  intro n
  rw [Real.volume_Ioc]

end QOU.Archimedean

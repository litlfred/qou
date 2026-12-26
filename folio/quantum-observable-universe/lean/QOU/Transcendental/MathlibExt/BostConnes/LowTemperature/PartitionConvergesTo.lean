import QOU.Transcendental.MathlibExt.BostConnes.LowTemperature
import QOU.Core.CutLimit

/-!
# The partition function as a located cut

For `β > 1` the partition function `Z = Σ n^(-β)` is the point of the located cut of its partial sums.
This routes `partition` through the cut layer of `QOU.Core.CutLimit` (owner ruling 2026-11-30,
"push coev").

Archimedean step: T3 partition_convergesTo
-/

set_option autoImplicit false

namespace BostConnes

/-- **The partition function is a located cut.** For `β > 1`, the partial sums `Σ_{n<M} n^(-β)`
converge, as a located cut, to `partition β`. -/
theorem partition_convergesTo {β : ℝ} (hβ : 1 < β) :
    QOU.Core.CutLimit.ConvergesTo (fun M => ∑ n ∈ Finset.range M, pw β n) (partition β) := by
  refine QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.1 (summable_pw hβ).hasSum.tendsto_sum_nat ε hε
  exact ⟨M, fun n hn => by simpa [Real.dist_eq, partition] using hM n hn⟩

end BostConnes

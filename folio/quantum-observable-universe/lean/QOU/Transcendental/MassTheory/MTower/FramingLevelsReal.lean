import QOU.MassTheory.MTower.FramingLevels
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Archimedean `Real.log` Chirality Selection for `FramingLevels` (`ℝ`, `q > 1`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/FramingLevels.lean`:
proves `negative_framings_not_summable`.
-/

set_option autoImplicit false

namespace QOU.MTower.FramingLevels

theorem negative_framings_not_summable {q : ℝ} (hq : 1 < q) {x : ℝ} (hx : 0 < x) :
    ¬ Summable (fun m : ℕ => Real.log (1 + x * q ^ (2 * m + 1))) := by
  intro hs
  have ht := hs.tendsto_atTop_zero
  have hpos : 0 < Real.log (1 + x) := Real.log_pos (by linarith)
  have hge : ∀ m : ℕ, Real.log (1 + x) ≤ Real.log (1 + x * q ^ (2 * m + 1)) := by
    intro m
    have h1 : 1 ≤ q ^ (2 * m + 1) := one_le_pow₀ hq.le
    refine Real.log_le_log (by linarith) ?_
    nlinarith
  have := ht.eventually (gt_mem_nhds hpos)
  obtain ⟨m, hm⟩ := this.exists
  linarith [hge m]

end QOU.MTower.FramingLevels

import QOU.Transcendental.MathlibExt.StirlingRobbins.LogStirlingSeqSubLeRobbins
import Mathlib.Analysis.SpecialFunctions.Stirling

/-!
# `StirlingRobbins`, step 3 of 9: `log_stirlingSeq_sub_log_sqrt_pi_le`

Split from `QOU.Transcendental.MathlibExt.StirlingRobbins` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_stirlingSeq_sub_log_sqrt_pi_le
-/

namespace MathlibExt
open Real Filter Stirling
open scoped Topology Nat

/-- **`log σ(n) − log √π ≤ 1/(12n)`** for `n ≠ 0`, where `σ = stirlingSeq`.

The telescoping bound summed to infinity against `tendsto_stirlingSeq_sqrt_pi`. -/
theorem log_stirlingSeq_sub_log_sqrt_pi_le {n : ℕ} (hn : n ≠ 0) :
    Real.log (stirlingSeq n) - Real.log (Real.sqrt π) ≤ 1 / (12 * (n : ℝ)) := by
  obtain ⟨p, rfl⟩ : ∃ p, n = p + 1 := ⟨n - 1, by omega⟩
  have hsqrt : (0 : ℝ) < Real.sqrt π := Real.sqrt_pos.mpr Real.pi_pos
  have hlim : Tendsto (fun m : ℕ => Real.log (stirlingSeq (m + 1))) atTop
      (𝓝 (Real.log (Real.sqrt π))) :=
    (Real.continuousAt_log (ne_of_gt hsqrt)).tendsto.comp
      (tendsto_stirlingSeq_sqrt_pi.comp (tendsto_add_atTop_nat 1))
  have hbd : ∀ᶠ m : ℕ in atTop,
      Real.log (stirlingSeq (p + 1)) - 1 / (12 * ((p : ℝ) + 1))
        ≤ Real.log (stirlingSeq (m + 1)) := by
    filter_upwards [eventually_ge_atTop p] with m hm
    have hpos : (0 : ℝ) < 1 / (12 * ((m : ℝ) + 1)) := by positivity
    linarith [log_stirlingSeq_sub_le_robbins hm]
  have := ge_of_tendsto hlim hbd
  push_cast
  linarith
end MathlibExt

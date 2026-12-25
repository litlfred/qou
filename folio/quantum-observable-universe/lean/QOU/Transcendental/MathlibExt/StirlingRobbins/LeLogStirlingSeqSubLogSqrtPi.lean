import QOU.Transcendental.MathlibExt.StirlingRobbins.LogStirlingSeqSubGeRobbins
import Mathlib.Analysis.SpecialFunctions.Stirling

/-!
# `StirlingRobbins`, step 7 of 9: `le_log_stirlingSeq_sub_log_sqrt_pi`

Split from `QOU.Transcendental.MathlibExt.StirlingRobbins` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 le_log_stirlingSeq_sub_log_sqrt_pi
-/

namespace MathlibExt
open Real Filter Stirling
open scoped Topology Nat

/-- **`1/(12n+1) ≤ log σ(n) − log √π`** for `n ≠ 0` — Robbins' lower refinement,
the counterpart of `log_stirlingSeq_sub_log_sqrt_pi_le`. -/
theorem le_log_stirlingSeq_sub_log_sqrt_pi {n : ℕ} (hn : n ≠ 0) :
    1 / (12 * (n : ℝ) + 1) ≤ Real.log (stirlingSeq n) - Real.log (Real.sqrt π) := by
  obtain ⟨p, rfl⟩ : ∃ p, n = p + 1 := ⟨n - 1, by omega⟩
  have hsqrt : (0 : ℝ) < Real.sqrt π := Real.sqrt_pos.mpr Real.pi_pos
  have hlim : Tendsto (fun m : ℕ => Real.log (stirlingSeq (m + 1))) atTop
      (𝓝 (Real.log (Real.sqrt π))) :=
    (Real.continuousAt_log (ne_of_gt hsqrt)).tendsto.comp
      (tendsto_stirlingSeq_sqrt_pi.comp (tendsto_add_atTop_nat 1))
  -- the telescoping bound is not a constant bound on `log σ`, so shift by the
  -- vanishing tail: `m ↦ log σ(m+1) − 1/(12(m+1)+1)` is antitone with the same limit.
  have htend0 : Tendsto (fun m : ℕ => 1 / (12 * ((m : ℝ) + 1) + 1)) atTop (𝓝 0) := by
    have hmono : Tendsto (fun m : ℕ => 12 * ((m : ℝ) + 1) + 1) atTop atTop := by
      refine tendsto_atTop_mono (fun m => ?_) tendsto_natCast_atTop_atTop
      have : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
      linarith
    simpa only [one_div, Pi.inv_def] using hmono.inv_tendsto_atTop
  have hlim2 : Tendsto
      (fun m : ℕ => Real.log (stirlingSeq (m + 1)) - 1 / (12 * ((m : ℝ) + 1) + 1))
      atTop (𝓝 (Real.log (Real.sqrt π) - 0)) := hlim.sub htend0
  have hbd : ∀ᶠ m : ℕ in atTop,
      Real.log (stirlingSeq (m + 1)) - 1 / (12 * ((m : ℝ) + 1) + 1)
        ≤ Real.log (stirlingSeq (p + 1)) - 1 / (12 * ((p : ℝ) + 1) + 1) := by
    filter_upwards [eventually_ge_atTop p] with m hm
    linarith [log_stirlingSeq_sub_ge_robbins hm]
  have := le_of_tendsto hlim2 hbd
  push_cast
  linarith
end MathlibExt

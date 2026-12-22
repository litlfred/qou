import QOU.Transcendental.Realisation.ModularSlotRealisation.QOscillatorLogTrace
import Mathlib.LinearAlgebra.Prod
import QOU.Core.ModularSlotWeight
import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DeltaEqDeltaB3

/-!
# `ModularSlotRealisation`, step 5 of 6: `qTrilog_summable`

Split from `QOU.Transcendental.Realisation.ModularSlotRealisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qTrilog_summable
-/

set_option autoImplicit false


namespace QOU.Transcendental.Realisation.ModularSlotRealisation

open Real MeasureTheory
open QOU.Archimedean.FormCMasslessBoseLine
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Core.ModularSlotWeight


theorem qTrilog_summable {l t : ℝ} (hl0 : 0 ≤ l) (hl1 : l < 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    Summable (qTrilogTerm l t) := by
  unfold qTrilogTerm
  have hs : Summable fun n : ℕ => (1 - l)⁻¹ * (1 / ((n + 1 : ℕ) : ℝ) ^ 3) :=
    ((summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num))).mul_left _
  refine hs.of_nonneg_of_le (fun n => ?_) (fun n => ?_)
  · have : 0 < 1 - l ^ (n + 1) := by
      have h : l ^ (n + 1) < 1 := pow_lt_one₀ hl0 hl1 (Nat.succ_ne_zero n); linarith
    positivity
  · have hln : l ^ (n + 1) ≤ l := pow_le_of_le_one hl0 hl1.le (Nat.succ_ne_zero n)
    have hd : 0 < 1 - l := by linarith
    have hd' : 1 - l ≤ 1 - l ^ (n + 1) := by linarith
    have hN : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ 3 := by positivity
    have htn : t ^ (n + 1) ≤ 1 := pow_le_one₀ ht0 ht1
    rw [div_le_iff₀ (mul_pos hN (by linarith))]
    have hk : (1 - l)⁻¹ * (1 / ((n + 1 : ℕ) : ℝ) ^ 3) * (((n + 1 : ℕ) : ℝ) ^ 3 * (1 - l ^ (n + 1)))
        = (1 - l ^ (n + 1)) / (1 - l) := by field_simp
    rw [hk, le_div_iff₀ hd]
    nlinarith [pow_nonneg ht0 (n + 1)]


end QOU.Transcendental.Realisation.ModularSlotRealisation

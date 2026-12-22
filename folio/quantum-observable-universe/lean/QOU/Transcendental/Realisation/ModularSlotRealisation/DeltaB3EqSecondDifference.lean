import QOU.Transcendental.Realisation.ModularSlotRealisation.QTrilogSummable
import Mathlib.LinearAlgebra.Prod
import QOU.Core.ModularSlotWeight
import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DeltaEqDeltaB3

/-!
# `ModularSlotRealisation`, step 6 of 6: `deltaB3_eq_second_difference`

Split from `QOU.Transcendental.Realisation.ModularSlotRealisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deltaB3_eq_second_difference
-/

set_option autoImplicit false


namespace QOU.Transcendental.Realisation.ModularSlotRealisation

open Real MeasureTheory
open QOU.Archimedean.FormCMasslessBoseLine
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Core.ModularSlotWeight


/-- **The slot is the second modular difference of the q-trilogarithm.** For `q > 1`,
`λ = q⁻²`: `δ = Λ_λ(1) − 2 Λ_λ(λ) + Λ_λ(λ²)`. Termwise this is
`(1 − 2λⁿ + λ²ⁿ)/(1 − λⁿ) = 1 − λⁿ`. -/
theorem deltaB3_eq_second_difference {q : ℝ} (hq : 1 < q) :
    deltaB3 q = ∑' n, qTrilogTerm (modularEigen q) 1 n
      - 2 * ∑' n, qTrilogTerm (modularEigen q) (modularEigen q) n
      + ∑' n, qTrilogTerm (modularEigen q) (modularEigen q ^ 2) n := by
  set l := modularEigen q with hl
  have hl0 : 0 ≤ l := by rw [hl, modularEigen]; positivity
  have hl1 : l < 1 := by
    rw [hl, modularEigen]; apply inv_lt_one_of_one_lt₀; nlinarith
  have s1 := qTrilog_summable hl0 hl1 zero_le_one le_rfl
  have s2 := qTrilog_summable hl0 hl1 hl0 hl1.le
  have s3 := qTrilog_summable hl0 hl1 (pow_nonneg hl0 2) (pow_le_one₀ hl0 hl1.le)
  unfold deltaB3
  rw [← tsum_mul_left, ← s1.tsum_sub (s2.mul_left 2), ← (s1.sub (s2.mul_left 2)).tsum_add s3]
  congr 1
  funext n
  unfold qTrilogTerm
  have hne : 1 - l ^ (n + 1) ≠ 0 := by
    have h : l ^ (n + 1) < 1 := pow_lt_one₀ hl0 hl1 (Nat.succ_ne_zero n); linarith
  have hN : ((n + 1 : ℕ) : ℝ) ≠ 0 := by positivity
  have hsq : (l ^ 2) ^ (n + 1) = (l ^ (n + 1)) ^ 2 := by rw [← pow_mul, ← pow_mul, mul_comm]
  rw [show (q ^ 2)⁻¹ = l from rfl, one_pow, hsq]
  generalize l ^ (n + 1) = a at hne ⊢
  generalize ((n + 1 : ℕ) : ℝ) = N at hN ⊢
  have hN3 : N ^ 3 ≠ 0 := pow_ne_zero 3 hN
  field_simp
  ring


end QOU.Transcendental.Realisation.ModularSlotRealisation

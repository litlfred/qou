import QOU.Transcendental.Realisation.ModularSlotRealisation.QOscTermFibreK
import Mathlib.LinearAlgebra.Prod
import QOU.Core.ModularSlotWeight
import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DeltaEqDeltaB3

/-!
# `ModularSlotRealisation`, step 3 of 6: `qOscTerm_fibre_n`

Split from `QOU.Transcendental.Realisation.ModularSlotRealisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qOscTerm_fibre_n
-/

set_option autoImplicit false


namespace QOU.Transcendental.Realisation.ModularSlotRealisation

open Real MeasureTheory
open QOU.Archimedean.FormCMasslessBoseLine
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Core.ModularSlotWeight


/-- Fibre over `n`: the geometric sum in `k`. -/
theorem qOscTerm_fibre_n {x p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    HasSum (fun k : ℕ => qOscTerm x p (k, n))
      (x ^ (n + 1) / (((n + 1 : ℕ) : ℝ) * (1 - p ^ (n + 1)))) := by
  have hpn0 : 0 ≤ p ^ (n + 1) := pow_nonneg hp0 _
  have hpn1 : p ^ (n + 1) < 1 := pow_lt_one₀ hp0 hp1 (Nat.succ_ne_zero n)
  have hgeo := (hasSum_geometric_of_lt_one hpn0 hpn1).mul_left (x ^ (n + 1) / ((n : ℝ) + 1))
  have hne : (1 : ℝ) - p ^ (n + 1) ≠ 0 := by linarith
  have hn1 : (n : ℝ) + 1 ≠ 0 := by positivity
  convert hgeo using 1
  · funext k
    unfold qOscTerm
    rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm k (n + 1)]
    ring
  · push_cast
    field_simp


end QOU.Transcendental.Realisation.ModularSlotRealisation

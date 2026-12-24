import QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real.NoAdditiveSlotLaw
import QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSBounds
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `NamedChoiceAttackN18N25Real`, step 3 of 3: `slotF_unbounded`

Split from `QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `NamedChoiceAttackN18N25Real.lean`, which holds step 1.

Archimedean step: T3 slotF_unbounded
-/

set_option autoImplicit false
namespace QOU.MTower.NamedChoiceAttack
open QOU.MTower.ColourFidelity

/-- The slot functional is unbounded in its argument: the orientation `f(R̂)` diverges as `R̂ → ∞`. -/
theorem slotF_unbounded {q : ℝ} (hq : 1 < q) (B : ℝ) :
    ∃ X : ℝ, 0 ≤ X ∧ ∀ x : ℝ, X ≤ x → B ≤ slotF q x := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  set b := max (B / (q - q⁻¹)) 0 with hb
  refine ⟨q * Real.exp b, by positivity, fun x hx => ?_⟩
  have hx0 : 0 ≤ x := le_trans (by positivity) hx
  have hs := slotF_summable hq hx0
  have h0 : Real.log (1 + x * (q ^ (2 * 0 + 1))⁻¹) ≤
      ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) :=
    hs.le_tsum 0 (fun j _ => Real.log_nonneg (by
      have : 0 ≤ x * (q ^ (2 * j + 1))⁻¹ := by positivity
      linarith))
  have hexp : Real.exp b ≤ 1 + x * (q ^ (2 * 0 + 1))⁻¹ := by
    have : Real.exp b ≤ x * (q ^ (2 * 0 + 1))⁻¹ := by
      have h' : q * Real.exp b ≤ x := hx
      simp only [Nat.mul_zero, Nat.zero_add, pow_one]
      rw [le_mul_inv_iff₀ hq0]
      linarith
    linarith
  have hlog : b ≤ Real.log (1 + x * (q ^ (2 * 0 + 1))⁻¹) := by
    rw [Real.le_log_iff_exp_le (by positivity)]
    exact hexp
  have hB : B / (q - q⁻¹) ≤ ∑' m : ℕ, Real.log (1 + x * (q ^ (2 * m + 1))⁻¹) :=
    le_trans (le_trans (le_max_left _ _) hlog) h0
  unfold slotF
  rw [div_le_iff₀ hh] at hB
  linarith

end QOU.MTower.NamedChoiceAttack

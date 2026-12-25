import QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSBounds
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `NamedChoiceAttackN18N25Real`, step 2 of 3: `no_additive_slot_law`

Split from `QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `NamedChoiceAttackN18N25Real.lean`, which holds step 1.

Archimedean step: T3 no_additive_slot_law
-/

set_option autoImplicit false
namespace QOU.MTower.NamedChoiceAttack
open QOU.MTower.ColourFidelity

/-- No law making `g = f − f(1)` additive on products in `(0, 1]` exists for the slot functional. -/
theorem no_additive_slot_law {q : ℝ} (hq : 1 < q) :
    ¬ ∀ x y : ℝ, 0 < x → x ≤ 1 → 0 < y → y ≤ 1 →
      slotF q (x * y) - slotF q 1 = (slotF q x - slotF q 1) + (slotF q y - slotF q 1) := by
  intro H
  have hc : 0 < slotF q 1 := slotF_one_pos hq
  have hc1 : slotF q 1 ≤ 1 := slotF_le_self hq (zero_le_one' ℝ)
  have ht0 : 0 < slotF q 1 / 2 := by positivity
  have ht1 : slotF q 1 / 2 ≤ 1 := by linarith
  have hft : slotF q (slotF q 1 / 2) ≤ slotF q 1 / 2 := slotF_le_self hq ht0.le
  have h2 := H _ _ ht0 ht1 ht0 ht1
  have ht2 : 0 < slotF q 1 / 2 * (slotF q 1 / 2) := by positivity
  have ht21 : slotF q 1 / 2 * (slotF q 1 / 2) ≤ 1 := by nlinarith
  have h3 := H _ _ ht2 ht21 ht0 ht1
  have hnn : 0 ≤ slotF q (slotF q 1 / 2 * (slotF q 1 / 2) * (slotF q 1 / 2)) :=
    slotF_nonneg hq (by positivity)
  linarith

end QOU.MTower.NamedChoiceAttack

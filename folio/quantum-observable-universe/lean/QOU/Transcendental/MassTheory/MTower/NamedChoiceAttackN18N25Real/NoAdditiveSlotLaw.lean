import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real.SlotFOnePos

/-!
# `no_additive_slot_law`

One link of `QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real`:
Attack on N18 and N25: two scope-limited results on the colour–fidelity chart.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 no_additive_slot_law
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

/-! ## N25 -/

end QOU.MTower.NamedChoiceAttack

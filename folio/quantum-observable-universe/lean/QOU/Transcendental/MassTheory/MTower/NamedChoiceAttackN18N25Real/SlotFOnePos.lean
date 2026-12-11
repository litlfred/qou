import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `slotF_one_pos`

One link of `QOU.Transcendental.MassTheory.MTower.NamedChoiceAttackN18N25Real`:
Attack on N18 and N25: two scope-limited results on the colour–fidelity chart.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 slotF_one_pos
-/

set_option autoImplicit false
namespace QOU.MTower.NamedChoiceAttack
open QOU.MTower.ColourFidelity

theorem slotF_one_pos {q : ℝ} (hq : 1 < q) : 0 < slotF q 1 := by
  have hq0 : 0 < q := by linarith
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hs := slotF_summable hq (zero_le_one' ℝ)
  have h0 : Real.log (1 + 1 * (q ^ (2 * 0 + 1))⁻¹) ≤
      ∑' m : ℕ, Real.log (1 + 1 * (q ^ (2 * m + 1))⁻¹) :=
    hs.le_tsum 0 (fun j _ => Real.log_nonneg (by
      have : 0 ≤ 1 * (q ^ (2 * j + 1))⁻¹ := by positivity
      linarith))
  have hlog : 0 < Real.log (1 + 1 * (q ^ (2 * 0 + 1))⁻¹) := by
    apply Real.log_pos
    have : 0 < 1 * (q ^ (2 * 0 + 1))⁻¹ := by positivity
    linarith
  unfold slotF
  exact mul_pos hh (lt_of_lt_of_le hlog h0)

end QOU.MTower.NamedChoiceAttack

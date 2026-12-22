/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic
import QOU.BraidsAndKnots.QSubstrate
import QOU.StandardModel.ElectroweakBringSchwingerBridge

/-!
# `ewNvProton_cut_certified` proton-pin boxes, step 1 of 2: the `π`-free enclosures at `q_0`
(`qou-vewd`, gap G1)

`q_0` is a decimal literal (`QOU.HeckeAlgebra.QSubstrate.q_0`), so every `q_0`-only quantity
(`[n]_{q_0}`, the dressed tree complexity, the loop contraction) is an exact rational and is
enclosed here to `10⁻¹⁵` by `norm_num`, with no `π` and no analytic API. The `π` step is
`QOU.Transcendental.StandardModel.ElectroweakConditionalDischargeReal.ProtonBox`.
-/

set_option autoImplicit false

namespace QOU.StandardModel
namespace ElectroweakConditionalDischarge

open QOU.QInteger (qIntBal)
open QOU.HeckeAlgebra.QSubstrate (q_0)

/-- Exact enclosures of the `q_0`-only quantities (pure `norm_num` on the decimal literal). -/
theorem q0_quantity_bounds :
    (262100163820666953 / 1000000000000000 : ℝ) < ewDressedTreeComplexity q_0 ∧
    ewDressedTreeComplexity q_0 < (262100163820666960 / 1000000000000000 : ℝ) ∧
    (25136210833839 / 100000000000000 : ℝ) < qIntBal q_0 2 / 8 ∧
    qIntBal q_0 2 / 8 < (25136210833840 / 100000000000000 : ℝ) ∧
    (10986084724212 / 1000000000000000 : ℝ) < ewLoopContraction q_0 * (qIntBal q_0 2 / 8) ∧
    ewLoopContraction q_0 * (qIntBal q_0 2 / 8) < (10986084724213 / 1000000000000000 : ℝ) := by
  unfold ewDressedTreeComplexity ewBareCrossingComplexity ewLoopContraction q_0
  simp only [QOU.QInteger.qIntBal_def, Ring.inverse_eq_inv']
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

/-- Bounds for a product of two positive quantities. -/
theorem mul_enclose {a b x y u v : ℝ} (ha : a < x) (hb : x < b) (hu : u < y) (hv : y < v)
    (hapos : 0 ≤ a) (hupos : 0 ≤ u) :
    a * u < x * y ∧ x * y < b * v := by
  have hxpos : 0 < x := lt_of_le_of_lt hapos ha
  have hypos : 0 < y := lt_of_le_of_lt hupos hu
  constructor
  · exact mul_lt_mul'' ha hu hapos hupos
  · have hbpos : 0 < b := hxpos.trans hb
    calc x * y < b * y := mul_lt_mul_of_pos_right hb hypos
      _ < b * v := mul_lt_mul_of_pos_left hv hbpos

end ElectroweakConditionalDischarge
end QOU.StandardModel

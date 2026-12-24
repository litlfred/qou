import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Order.Filter.Basic
import Mathlib.Topology.Order.Basic
import Mathlib.Tactic.Linarith

/-!
# `MobiusRegulator`, step 1 of 7: `integral_inv_sq_of_pos`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MobiusRegulator.lean`.

Archimedean step: T3 integral_inv_sq_of_pos
-/

open Filter Topology intervalIntegral

namespace QOU.MobiusRegulator

/-! ## (a) The Bryson–Freedman–He–Wang elementary integral -/

/-- Inner integral: `∫_ε^{b} v⁻² dv = 1/ε − 1/b` for `0 < ε`, `0 < b`. -/
theorem integral_inv_sq_of_pos {ε b : ℝ} (hε : 0 < ε) (hb : 0 < b) :
    ∫ v in ε..b, (v ^ 2)⁻¹ = 1 / ε - 1 / b := by
  have h0 : (0 : ℝ) ∉ Set.uIcc ε b := by
    intro h
    rcases Set.mem_uIcc.mp h with h | h
    · linarith [h.1]
    · linarith [h.1]
  have hfun : (fun v : ℝ => (v ^ 2)⁻¹) = fun v : ℝ => v ^ (-2 : ℤ) := by
    funext v
    rw [zpow_neg]
    norm_cast
  rw [hfun, integral_zpow (Or.inr ⟨by norm_num, h0⟩)]
  have hε0 : ε ≠ 0 := hε.ne'
  have hb0 : b ≠ 0 := hb.ne'
  push_cast
  norm_num
  field_simp
  ring

end QOU.MobiusRegulator

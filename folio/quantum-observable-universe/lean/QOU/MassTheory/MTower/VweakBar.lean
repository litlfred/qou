import Mathlib.Tactic
import QOU.Core.QStep

/-!
# F8h: bar parity of the v_weak fixed point, and the size of its bar defect

Front F8h (epic `qou-mfx2`); pre-registration `computations/probes/mtower/f8h_preregistration.md`,
probe `computations/probes/mtower/f8h_vweak_bar_probe.py`. The tree-term bar parity
`T(q⁻¹)·q² = T(q)` is already proved in `QOU.StandardModel.EwVevGaps.ewTreeF_bar`. This file adds:

* `hbar_bar`: the loop variable `ħ_q = 1 − q⁻¹` is not bar-invariant: `ħ_{q⁻¹} = ħ_q` iff `q = q⁻¹`.
  Its bar-even replacement `h² = (q − q⁻¹)²` is invariant (`hsq_bar`).
* `zD_bar_ratio`: at convention D (`z_D = q³/(q² + 1)`, `h = q − q⁻¹`), `z_D = q⁴ (z_D − h)`, i.e.
  `z_D / bar z_D = q⁴`: the Markov weight of one crossing breaks bar by `q⁴`.
* `tree_defect_half_crossing`: the tree's bar defect `q²` squares to `z_D / bar z_D`, so the
  prefactor `q` carries exactly half a crossing's Markov bar defect. This is an identity, not a
  derivation of the prefactor: no half-crossing source is known.

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.VweakBar

variable {K : Type*} [Field K]

/-- `ħ_q = 1 − q⁻¹`. -/
def hbarq (q : K) : K := QOU.Core.QStep.stepBwd q⁻¹
theorem hbar_bar (q : K) : hbarq q⁻¹ = hbarq q ↔ q = q⁻¹ := by
  unfold hbarq; rw [inv_inv]; constructor <;> intro h <;> linear_combination -h

theorem hsq_bar (q : K) : (q⁻¹ - q⁻¹⁻¹) ^ 2 = (q - q⁻¹) ^ 2 := by
  rw [inv_inv]; ring

/-- `z_D = q⁴ (z_D − h)`: one crossing's Markov weight changes by `q⁴` under bar. -/
theorem zD_bar_ratio (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    q ^ 3 / (q ^ 2 + 1) = q ^ 4 * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) := by
  field_simp
  ring

/-- The tree's bar defect `q²` (`EwVevGaps.ewTreeF_bar`) squares to `z_D / bar z_D`. -/
theorem tree_defect_half_crossing (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    (q ^ 2) ^ 2 * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q ^ 3 / (q ^ 2 + 1) := by
  field_simp
  ring

end QOU.MTower.VweakBar

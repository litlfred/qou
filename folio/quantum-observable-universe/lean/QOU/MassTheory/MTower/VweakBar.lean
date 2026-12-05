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

variable {K : Type*} [CommRing K]

/-- `ħ_q = 1 − q⁻¹`, for an invertible parameter `q : Kˣ`. -/
def hbarq (q : Kˣ) : K := QOU.Core.QStep.stepBwd (↑q⁻¹ : K)

theorem hbar_bar (q : Kˣ) : hbarq q⁻¹ = hbarq q ↔ q = q⁻¹ := by
  unfold hbarq; rw [inv_inv]; constructor
  · intro h; ext; linear_combination -h
  · intro h; rw [← h]

theorem hsq_bar (q : Kˣ) : ((↑q⁻¹ : K) - ↑q⁻¹⁻¹) ^ 2 = ((q : K) - ↑q⁻¹) ^ 2 := by
  rw [inv_inv]; ring

/-- `z_D = q⁴ (z_D − h)`: one crossing's Markov weight changes by `q⁴` under bar.
Here `z_D = q³ · (q² + 1)⁻¹`, with `q² + 1` a unit. -/
theorem zD_bar_ratio (q : Kˣ) (h2 : IsUnit ((q : K) ^ 2 + 1)) :
    (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) =
      (q : K) ^ 4 * ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) - ((q : K) - ↑q⁻¹)) := by
  have e := Ring.mul_inverse_cancel _ h2
  have hq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  · linear_combination (-(q : K)^3*((q : K)^5*Ring.inverse ((q : K) ^ 2
      + 1)*(↑q⁻¹ : K) - (q : K)^4*Ring.inverse ((q : K) ^ 2 + 1)
      + (q : K)^2 - (q : K)*Ring.inverse ((q : K) ^ 2 + 1)*(↑q⁻¹ : K) - (q : K)*(↑q⁻¹ : K)
      + Ring.inverse ((q : K) ^ 2 + 1))) * e + ((q : K)^3*Ring.inverse ((q : K) ^ 2
      + 1)*((q : K)^2 + 1)*((q : K)^4*Ring.inverse ((q : K) ^ 2
      + 1) - (q : K)^2 - Ring.inverse ((q : K) ^ 2 + 1))) * hq

/-- The tree's bar defect `q²` (`EwVevGaps.ewTreeF_bar`) squares to `z_D / bar z_D`. -/
theorem tree_defect_half_crossing (q : Kˣ) (h2 : IsUnit ((q : K) ^ 2 + 1)) :
    ((q : K) ^ 2) ^ 2 * ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) - ((q : K) - ↑q⁻¹)) =
      (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) := by
  linear_combination -(zD_bar_ratio q h2)

end QOU.MTower.VweakBar

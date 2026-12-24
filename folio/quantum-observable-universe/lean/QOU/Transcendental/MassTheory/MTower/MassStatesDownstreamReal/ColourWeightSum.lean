import QOU.MassTheory.MTower.MassStatesDownstream
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.TowerMassSBounds

/-!
# `MassStatesDownstreamReal`, step 1 of 2: `colour_weight_sum`

Split from `QOU.Transcendental.MassTheory.MTower.MassStatesDownstreamReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassStatesDownstreamReal.lean`.

Archimedean step: T2 colour_weight_sum
-/

set_option autoImplicit false
namespace QOU.MTower.MassStatesDownstream

open QOU.MTower.SuqStates (qi)

/-- **Σ w_k = [2]², in the state form.** The colour weights written as the Markov state
`qdim V_k / qdim(V₁)^k` sum to `[2]²` for real `q > 1`. Wires the corpus proof
`ColourFidelity.colourWeight_hasSum` through `SuqStates.markovState_eq_qdim`. -/
theorem colour_weight_sum (q : ℝ) (hq : 1 < q) :
    HasSum (fun k => qi (q + q⁻¹) (k + 1) / qi (q + q⁻¹) 2 ^ k) ((q + q⁻¹) ^ 2) := by
  have e : (fun k => qi (q + q⁻¹) (k + 1) / qi (q + q⁻¹) 2 ^ k) =
      QOU.MTower.ColourFidelity.colourWeight q q⁻¹ := by
    funext k
    have hq0 : q ≠ 0 := by positivity
    have hd : q - q⁻¹ ≠ 0 := sub_ne_zero.mpr (lt_trans (inv_lt_one_of_one_lt₀ hq) hq).ne'
    have h := QOU.MTower.SuqStates.markovState_eq_qdim (Units.mk0 q hq0)
      (by simpa only [Units.val_inv_eq_inv_val, Units.val_mk0] using isUnit_iff_ne_zero.mpr hd) k
    simp only [Units.val_inv_eq_inv_val, Units.val_mk0, Ring.inverse_eq_inv',
      ← div_eq_mul_inv] at h
    exact h.symm
  rw [e]
  exact QOU.MTower.ColourFidelity.colourWeight_hasSum hq

end QOU.MTower.MassStatesDownstream

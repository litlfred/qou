import QOU.MassTheory.MTower.MassStatesDownstream
import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal

/-!
# Archimedean `HasSum` Specialisation of `MassStatesDownstream` (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/MassStatesDownstream.lean`:
proves `colour_weight_sum` (`Σ_k w_k = [2]²` for real `q > 1`). No `sorry`, no axiom.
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

/-- **Exact closed-form colour-weight tail (`mtower_colour_fidelity.py` `T_exact` identity):**
for real `q > 1` and any cutoff `N`, the infinite tail `∑_{j ≥ 0} w_{j + N}` equals
`δ² · ([N+1]_q / δ^N − [N]_q / δ^{N+1})` with `δ = q + q⁻¹`. -/
theorem colour_weight_tail_hasSum (q : ℝ) (hq : 1 < q) (N : ℕ) :
    HasSum (fun j => qi (q + q⁻¹) (j + N + 1) / qi (q + q⁻¹) 2 ^ (j + N))
      ((q + q⁻¹) ^ 2 *
        (qi (q + q⁻¹) (N + 1) / (q + q⁻¹) ^ N - qi (q + q⁻¹) N / (q + q⁻¹) ^ (N + 1))) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hδ : q + q⁻¹ ≠ 0 := (add_pos hq0 (inv_pos.mpr hq0)).ne'
  have hfull := colour_weight_sum q hq
  have hshift := (hasSum_nat_add_iff' N).mpr hfull
  have hpart : (∑ i ∈ Finset.range N, qi (q + q⁻¹) (i + 1) / qi (q + q⁻¹) 2 ^ i) =
      (q + q⁻¹) ^ 2 *
        (1 - qi (q + q⁻¹) (N + 1) / (q + q⁻¹) ^ N + qi (q + q⁻¹) N / (q + q⁻¹) ^ (N + 1)) := by
    rw [(qi_vals (q + q⁻¹)).2.2.1]
    have h := colour_weight_partial_sum (q + q⁻¹) (isUnit_iff_ne_zero.mpr hδ) N
    simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h
    exact h
  rw [hpart] at hshift
  convert hshift using 1
  ring

end QOU.MTower.MassStatesDownstream

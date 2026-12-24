import QOU.Transcendental.MassTheory.MTower.MassStatesDownstreamReal.ColourWeightSum

/-!
# Archimedean `HasSum` Specialisation of `MassStatesDownstream` (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/MassStatesDownstream.lean`:
proves `colour_weight_sum` (`Σ_k w_k = [2]²` for real `q > 1`). No `sorry`, no axiom.

The earlier steps of this file are a chain of modules under `MassStatesDownstreamReal/`, one
archimedean step each (issue #12834).

Archimedean step: T2 colour_weight_tail_hasSum
-/
set_option autoImplicit false

namespace QOU.MTower.MassStatesDownstream

open QOU.MTower.SuqStates (qi)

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

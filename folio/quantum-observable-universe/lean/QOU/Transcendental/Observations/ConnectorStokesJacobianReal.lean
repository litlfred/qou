import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.HasSumInvPowInvHbarQ

/-!
# Transcendental `Real.exp` / `Real.log` Layer of `ConnectorStokesJacobian` (`F(q) = q / (ln q)²`)

Isolates the `HasDerivAt`, `Tendsto`, `Real.sinh`, and `HasSum` theorems of the Stokes Jacobian
behind `QOU/Transcendental/` (`qou-dk7p`), instantiating the ordered-field `1/12` Taylor squeeze
`stokesJacobian_sub_hbar_bounds_alg` from `QOU.Observations.ConnectorStokesJacobian`.

The earlier steps of this file are a chain of modules under `ConnectorStokesJacobianReal/`, one
archimedean step each (issue #12834).

Archimedean step: T2 hasSum_succ_mul_inv_pow_inv_hbarQ_sq
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-- `Σ_{n ≥ 0} (n + 1) q^{-n} = 1/ℏ_q²` for `q > 1`. -/
theorem hasSum_succ_mul_inv_pow_inv_hbarQ_sq {q : ℝ} (hq : 1 < q) :
    HasSum (fun n : ℕ => ((n : ℝ) + 1) * (q⁻¹) ^ n) ((hbarQ q)⁻¹ ^ 2) := by
  have h0 : 0 ≤ q⁻¹ := inv_nonneg.2 (by linarith)
  have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hn : ‖q⁻¹‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg h0]; exact h1
  have hA := hasSum_coe_mul_geometric_of_norm_lt_one hn
  have hB := hasSum_geometric_of_lt_one h0 h1
  have hne : (1 : ℝ) - q⁻¹ ≠ 0 := by linarith
  have hsum := hA.add hB
  have hf : (fun n : ℕ => ((n : ℝ) + 1) * (q⁻¹) ^ n)
      = fun n : ℕ => (n : ℝ) * (q⁻¹) ^ n + (q⁻¹) ^ n := by
    funext n; ring
  rw [hf]
  convert hsum using 1
  simp only [hbarQ, hbarQAlg, QStep.stepBwd, Ring.inverse_eq_inv']
  field_simp
  ring

end QOU.Observations.ConnectorStokesJacobian

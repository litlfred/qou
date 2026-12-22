import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction.QvolumeTermLogDeriv
import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction

/-!
# `MuonCarrierHeckeObstruction`, step 4 of 6: `tau_electron_log_deriv_at_one`

Split from `QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tau_electron_log_deriv_at_one
-/

namespace QOU.Transcendental.MuonCarrierHeckeObstruction

open Filter Topology Polynomial

/-- **`τ_e(1) = 1/2`, `τ_e'(1) = 3/2`**, so `q ∂_q log τ_e = 3` at `q = 1`: the writhe of
`σ₀σ₁σ₀`. -/
theorem tau_electron_log_deriv_at_one :
    tauE 1 = 1 / 2 ∧ HasDerivAt tauE (3 / 2) 1 ∧ 1 * (3 / 2) / tauE 1 = (3 : ℝ) := by
  have hv : tauE 1 = 1 / 2 := by norm_num [tauE]
  refine ⟨hv, ?_, by rw [hv]; norm_num⟩
  have hnum : HasDerivAt (fun q : ℝ => q ^ 3 * (q ^ 4 + 1))
      (3 * 1 ^ 2 * (1 ^ 4 + 1) + 1 ^ 3 * (4 * 1 ^ 3 + 0)) 1 := by
    have h3 : HasDerivAt (fun q : ℝ => q ^ 3) (3 * 1 ^ 2) 1 := by
      simpa using hasDerivAt_pow 3 (1 : ℝ)
    have h4 : HasDerivAt (fun q : ℝ => q ^ 4 + 1) (4 * 1 ^ 3 + 0) 1 := by
      simpa using (hasDerivAt_pow 4 (1 : ℝ)).add_const 1
    exact h3.mul h4
  have hden : HasDerivAt (fun q : ℝ => (q ^ 2 + 1) ^ 2) (2 * (1 ^ 2 + 1) * (2 * 1 + 0)) 1 := by
    have h2 : HasDerivAt (fun q : ℝ => q ^ 2 + 1) (2 * 1 + 0) 1 := by
      simpa using (hasDerivAt_pow 2 (1 : ℝ)).add_const 1
    have := h2.pow 2
    simpa [mul_comm, mul_assoc, mul_left_comm] using this
  have := hnum.div hden (by norm_num)
  unfold tauE
  convert this using 1
  norm_num

end QOU.Transcendental.MuonCarrierHeckeObstruction

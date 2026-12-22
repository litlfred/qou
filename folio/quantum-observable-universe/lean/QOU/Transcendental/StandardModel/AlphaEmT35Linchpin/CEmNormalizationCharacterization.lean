import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin.HadronLineJetBounds
import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin

/-!
# `AlphaEmT35Linchpin`, step 9 of 9: `cEm_normalization_characterization`

Split from `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cEm_normalization_characterization
-/


namespace QOU.StandardModel.AlphaEmT35Linchpin

open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)


/-- **Unique Zero-Parameter `c_em` Pinning Characterization (`cEm_normalization_characterization`):**
Characterizes the three parameter-free normalization conditions fixing `c_em` without empirical input:
1. **Monodromy log-coupling matching:** `c_em = -2 log (hadronLineParam α)` uniquely pins `c_em = α`.
2. **Chordal holonomy defect matching:** `c_em = 1 - (hadronLineParam α)²` uniquely pins
   `c_em = 1 - exp(-α)` (agreeing with `α` to `O(α²)` via `hadronLine_jet_bounds`).
3. **Categorical Lagrangian Reeb-scale matching:** equating the two-term nucleon Coulomb prefactor
   `(1 - q⁻¹)² * (c_em / 3)` (`NucleonQEDCovariance`) to the `CategoricalLagrangian` matter Reeb
   prefactor `(1 - q⁻¹) * (k / 3)` (`1 - q⁻¹ ≠ 0`) uniquely pins `c_em = k / (1 - q⁻¹)`. -/
theorem cEm_normalization_characterization (c_em α q k : ℝ) (hq1 : 1 - q⁻¹ ≠ 0) :
    (c_em = -2 * Real.log (hadronLineParam α) ↔ c_em = α) ∧
    (c_em = 1 - (hadronLineParam α) ^ 2 ↔ c_em = 1 - Real.exp (-α)) ∧
    ((1 - q⁻¹) ^ 2 * (c_em / 3) = (1 - q⁻¹) * (k / 3) ↔ c_em = k / (1 - q⁻¹)) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [show -2 * Real.log (hadronLineParam α) = -(2 * Real.log (hadronLineParam α)) by ring,
      two_log_hadronLineParam_eq_neg_alpha, neg_neg]
  · rw [hadronLineParam_sq]
  · constructor
    · intro h
      have h' : (1 - q⁻¹) * c_em = k := by
        have hmul : (1 - q⁻¹) * ((1 - q⁻¹) * c_em - k) = 0 := by linear_combination 3 * h
        rcases mul_eq_zero.mp hmul with hzero | hsub
        · exact absurd hzero hq1
        · linarith
      rw [eq_div_iff hq1, mul_comm]
      exact h'
    · rintro rfl
      field_simp [hq1]


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin

import QOU.Transcendental.StandardModel.NeutronOuterDressingEndpoint

/-!
# The first-order dressed rate is negative near the endpoint

Bean `qou-lpih`; overview in `NeutronOuterDressingEndpoint.lean`. No measured value enters.

Archimedean step: T3 dressed_rate_negative

-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.StandardModel.NeutronOuterDressingEndpoint

open QOU.StandardModel.NeutronOuterRadiativeCorrection Filter Topology Set

/-- **The dressed rate factor is negative near the endpoint**, for every `α > 0`. -/
theorem dressed_rate_negative (M : ℝ) {α Em : ℝ} (hα : 0 < α) (hEm : 1 < Em) :
    ∃ E, 1 < E ∧ E < Em ∧ 1 + α / (2 * Real.pi) * sirlinG M Em E < 0 := by
  have hc : 0 < α / (2 * Real.pi) := by positivity
  have h := (sirlinG_tendsto_atBot M hEm).const_mul_atBot hc
  obtain ⟨E, h1, h2⟩ := ((h.eventually_lt_atBot (-1)).and (Ioo_mem_nhdsLT hEm)).exists
  exact ⟨E, h2.1, h2.2, by linarith⟩

end QOU.StandardModel.NeutronOuterDressingEndpoint

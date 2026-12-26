import QOU.Transcendental.StandardModel.NeutronOuterDressingEndpoint.DressedRate

/-!
# A non-negative dressing is not the first-order formula at every energy

Bean `qou-lpih`; overview in `NeutronOuterDressingEndpoint.lean`. No measured value enters.

Archimedean step: T3 no_nonneg_dressing

-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.StandardModel.NeutronOuterDressingEndpoint

open QOU.StandardModel.NeutronOuterRadiativeCorrection Filter Topology Set

/-- **The conjecture as an identity at every energy is false for a rate.** Under the class the
factor `1 + dressing` cannot be non-negative on the whole spectrum. -/
theorem no_nonneg_dressing [i : OuterRadiativeDressingClass] :
    ¬ ∀ E, 1 < E → E < i.Em → 0 ≤ 1 + i.dressing E := by
  intro h
  obtain ⟨E, h1, h2, h3⟩ := dressed_rate_negative i.M i.alpha_pos i.endpoint_gt_one
  have := h E h1 h2
  rw [i.dressing_eq E h1 h2] at this
  linarith

end QOU.StandardModel.NeutronOuterDressingEndpoint

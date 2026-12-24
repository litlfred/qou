import QOU.Transcendental.StandardModel.NeutronOuterRadiativeCorrection

/-!
# The dressing class is inhabited by definition

Bean `qou-lpih`; overview in `NeutronOuterDressingEndpoint.lean`. No measured value enters.

Archimedean step: T3 class_inhabited

-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.StandardModel.NeutronOuterDressingEndpoint

open QOU.StandardModel.NeutronOuterRadiativeCorrection Filter Topology Set

/-- **The class holds for a dressing defined by the formula**, at any `α > 0`, `M`, `E_m > 1`. -/
theorem class_inhabited (α M Em : ℝ) (hα : 0 < α) (hEm : 1 < Em) :
    ∃ i : OuterRadiativeDressingClass, i.alpha = α ∧ i.M = M ∧ i.Em = Em :=
  ⟨⟨α, M, Em, fun E => α / (2 * Real.pi) * sirlinG M Em E, fun _ _ _ => rfl, hα, hEm⟩,
    rfl, rfl, rfl⟩

end QOU.StandardModel.NeutronOuterDressingEndpoint

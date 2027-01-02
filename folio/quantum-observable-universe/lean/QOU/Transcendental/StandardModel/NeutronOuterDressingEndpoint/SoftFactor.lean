import QOU.Transcendental.StandardModel.NeutronOuterDressingEndpoint
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The exponentiated endpoint factor

Bean `qou-lpih`; overview in `NeutronOuterDressingEndpoint.lean`. No measured value enters.

Archimedean step: T3 softFactor_pos_and_hasDerivAt

-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.StandardModel.NeutronOuterDressingEndpoint

open QOU.StandardModel.NeutronOuterRadiativeCorrection Filter Topology Set

/-- The exponentiated endpoint factor. -/
noncomputable def softFactor (Em E α : ℝ) : ℝ :=
  Real.exp (α / (2 * Real.pi) * (logCoeff E * Real.log (2 * (Em - E))))

/-- **The exponentiated factor** is positive, and its first-order term is the endpoint logarithm of
`(α/2π)·g`. -/
theorem softFactor_pos_and_hasDerivAt (Em E : ℝ) :
    (∀ α, 0 < softFactor Em E α) ∧
      HasDerivAt (softFactor Em E)
        (1 / (2 * Real.pi) * (logCoeff E * Real.log (2 * (Em - E)))) 0 := by
  refine ⟨fun _ => Real.exp_pos _, ?_⟩
  have h := ((((hasDerivAt_id (0 : ℝ)).div_const (2 * Real.pi)).mul_const
    (logCoeff E * Real.log (2 * (Em - E)))).exp)
  unfold softFactor
  simpa using h

end QOU.StandardModel.NeutronOuterDressingEndpoint

import QOU.Transcendental.MassTheory.IdealTetObtuseReduction.AtMostOneObtuse

/-!
# `IdealTetObtuseReduction`, step 2 of 3: `third_angle_acute_of_obtuse`

Split from `QOU.Transcendental.MassTheory.IdealTetObtuseReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetObtuseReduction.lean`.

Archimedean step: T3 third_angle_acute_of_obtuse
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open _root_.IdealTetrahedronConcavity

/-- **The reflected argument is acute.**  If `γ ≥ π/2` then `α + β = π − γ ≤ π/2`.
This is what makes the `−Λ(α+β)` term of `lob_sum_eq_reflected` an
acute-argument Lobachevsky value in the obtuse case. -/
theorem third_angle_acute_of_obtuse {α β γ : ℝ} (hγ : π / 2 ≤ γ)
    (hsum : α + β + γ = π) : α + β ≤ π / 2 := by
  linarith

end QOU.Archimedean

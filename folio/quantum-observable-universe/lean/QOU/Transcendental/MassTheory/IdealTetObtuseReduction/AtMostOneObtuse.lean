import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `IdealTetObtuseReduction`, step 1 of 3: `at_most_one_obtuse`

Split from `QOU.Transcendental.MassTheory.IdealTetObtuseReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetObtuseReduction.lean`.

Archimedean step: T3 at_most_one_obtuse
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open _root_.IdealTetrahedronConcavity

/-- **An admissible angle triple has at most one obtuse angle.**  If two of
`α, β, γ > 0` summing to `π` were both `≥ π/2`, the third would be `≤ 0`.  So
Milnor's obtuse case is a single configuration, not a family. -/
theorem at_most_one_obtuse {α β γ : ℝ} (hγ : 0 < γ)
    (hsum : α + β + γ = π) : ¬ (π / 2 ≤ α ∧ π / 2 ≤ β) := by
  rintro ⟨hae, hbe⟩
  linarith

end QOU.Archimedean

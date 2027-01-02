import QOU.Transcendental.MassTheory.RootHalfTurn.NormRootLe

/-!
# `continuous_P`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.RootCover`,
where the overview is.

Archimedean step: T3 continuous_P
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set

/-- The colour cubic is continuous in both variables. -/
lemma continuous_P : Continuous fun e : ℂ × ℂ => P e.1 e.2 := by unfold P; fun_prop

end QOU.Mass.RootHalfTurn

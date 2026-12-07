import QOU.Transcendental.MassTheory.TetVolAnalytic.IsOpenTetSimplex

/-!
# `TetVolAnalytic`, step 2 of 7: `isPreconnected_tetSimplex`

Split from `QOU.Transcendental.MassTheory.TetVolAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TetVolAnalytic.lean`.

Archimedean step: T1 isPreconnected_tetSimplex
-/

namespace QOU.Archimedean
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Real Set

/-- **The open angle simplex is preconnected** — the hypothesis the identity
theorem (`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`) consumes.
Immediate from its proved convexity. -/
theorem isPreconnected_tetSimplex : IsPreconnected tetSimplex :=
  convex_tetSimplex.isPreconnected

end QOU.Archimedean

import QOU.Transcendental.MassTheory.TetVolAnalytic.IsPreconnectedTetSimplex

/-!
# `TetVolAnalytic`, step 3 of 7: `tetSimplex_fst_mem_Ioo`

Split from `QOU.Transcendental.MassTheory.TetVolAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TetVolAnalytic.lean`.

Archimedean step: T1 tetSimplex_fst_mem_Ioo
-/

namespace QOU.Archimedean
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Real Set

/-- On the simplex the first angle lies in `(0, π)`. -/
theorem tetSimplex_fst_mem_Ioo {p : ℝ × ℝ} (hp : p ∈ tetSimplex) :
    p.1 ∈ Ioo 0 π :=
  ⟨hp.1, by linarith [hp.2.1, hp.2.2]⟩

end QOU.Archimedean

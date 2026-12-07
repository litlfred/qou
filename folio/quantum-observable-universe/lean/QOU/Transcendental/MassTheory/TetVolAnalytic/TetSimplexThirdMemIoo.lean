import QOU.Transcendental.MassTheory.TetVolAnalytic.TetSimplexSndMemIoo

/-!
# `TetVolAnalytic`, step 5 of 7: `tetSimplex_third_mem_Ioo`

Split from `QOU.Transcendental.MassTheory.TetVolAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TetVolAnalytic.lean`.

Archimedean step: T1 tetSimplex_third_mem_Ioo
-/

namespace QOU.Archimedean
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Real Set

/-- On the simplex the third angle `π − α − β` lies in `(0, π)`. -/
theorem tetSimplex_third_mem_Ioo {p : ℝ × ℝ} (hp : p ∈ tetSimplex) :
    Real.pi - p.1 - p.2 ∈ Ioo 0 π :=
  ⟨by linarith [hp.2.2], by linarith [hp.1, hp.2.1]⟩

end QOU.Archimedean

import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity

/-!
# `IdealTetrahedronVolumeConcavity`, step 1 of 11: `angleSimplex_convex`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcavity` so that each module carries one archimedean step.
The file's overview is in `IdealTetrahedronVolumeConcavity.lean`. Statement and proof unchanged.

Archimedean step: T3 angleSimplex_convex
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

theorem angleSimplex_convex : Convex ℝ angleSimplex := by
  rintro p ⟨hp1, hp2, hp3⟩ r ⟨hr1, hr2, hr3⟩ α β hα hβ hαβ
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  · exact QOU.Core.OrderedRingConvexity.convex_combo_pos hα hβ hαβ hp1 hr1
  · exact QOU.Core.OrderedRingConvexity.convex_combo_pos hα hβ hαβ hp2 hr2
  · have : α * p.1 + β * r.1 + (α * p.2 + β * r.2)
        = α * (p.1 + p.2) + β * (r.1 + r.2) := by ring
    rw [this]
    exact QOU.Core.OrderedRingConvexity.convex_combo_lt hα hβ hαβ hp3 hr3

end IdealTetrahedronConcavity

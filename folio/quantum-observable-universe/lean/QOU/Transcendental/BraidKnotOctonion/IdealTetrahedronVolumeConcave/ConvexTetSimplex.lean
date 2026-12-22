import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.TetVolSymm
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronVolumeConcave`, step 2 of 9: `convex_tetSimplex`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 convex_tetSimplex
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set
open _root_.IdealTetrahedronConcavity

/-- The simplex is convex (a finite intersection of open half-planes). -/
theorem convex_tetSimplex : Convex ℝ tetSimplex := by
  intro x hx y hy a b ha hb hab
  obtain ⟨hx1, hx2, hx3⟩ := hx
  obtain ⟨hy1, hy2, hy3⟩ := hy
  have e1 : (a • x + b • y).1 = a * x.1 + b * y.1 := by simp [Prod.smul_fst]
  have e2 : (a • x + b • y).2 = a * x.2 + b * y.2 := by simp [Prod.smul_snd]
  refine ⟨?_, ?_, ?_⟩
  · rw [e1]; exact QOU.Core.OrderedRingConvexity.convex_combo_pos ha hb hab hx1 hy1
  · rw [e2]; exact QOU.Core.OrderedRingConvexity.convex_combo_pos ha hb hab hx2 hy2
  · rw [e1, e2]
    have key := QOU.Core.OrderedRingConvexity.convex_combo_lt ha hb hab hx3 hy3
    nlinarith [key]
end QOU.Archimedean

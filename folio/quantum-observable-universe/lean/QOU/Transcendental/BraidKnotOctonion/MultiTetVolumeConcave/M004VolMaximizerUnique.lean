import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave.ConvexM004Polytope
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import Mathlib.Data.Fin.VecNotation
import QOU.Transcendental.BraidKnotOctonion.AngleStructureUniquenessTetVol

/-!
# `MultiTetVolumeConcave`, step 5 of 6: `m004Vol_maximizer_unique`

Split from `QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 m004Vol_maximizer_unique
-/


namespace QOU.Knot.MultiTetVolumeConcave

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Knot.AngleStructureUniqueness
set_option linter.unusedVariables false


/-- **The m004 coupled volume has at most one maximiser** — bean `qou-7425`, the
concrete multi-tetrahedron discharge of `qou-krvm` (ii) for the figure-eight knot.
Sorry-free, by the generic `totalVol_maximizer_unique` applied to the transcribed
SnapPy polytope.  (What remains open — the geometric identification that `totalVol`
IS the hyperbolic volume — is gap 1 in the file header, a sibling-bean matter, not
sorried here.) -/
theorem m004Vol_maximizer_unique {p q : Fin 2 → ℝ × ℝ}
    (hpK : p ∈ m004Polytope) (hp : ∀ z ∈ m004Polytope, totalVol z ≤ totalVol p)
    (hqK : q ∈ m004Polytope) (hq : ∀ z ∈ m004Polytope, totalVol z ≤ totalVol q) :
    p = q :=
  totalVol_maximizer_unique convex_m004Polytope (fun x hx i => hx.1 i)
    hpK hp hqK hq


end QOU.Knot.MultiTetVolumeConcave

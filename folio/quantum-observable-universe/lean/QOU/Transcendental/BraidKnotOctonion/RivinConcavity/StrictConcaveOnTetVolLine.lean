import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.Deriv2TetVolLineNeg
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 10 of 10: `strictConcaveOn_tetVolLine`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strictConcaveOn_tetVolLine
-/

namespace QOU.Knot.Rivin

open Real

/-- **RIVIN CONCAVITY FOR ONE IDEAL TETRAHEDRON.**

`Λ(α)+Λ(β)+Λ(γ)` is *strictly concave* along every line in the angle simplex —
i.e. along every direction `(u,v,w)` with `u+v+w = 0` that is not zero.

Since strict concavity on a convex set is exactly strict concavity along every
segment, this is Rivin's theorem for a single tetrahedron. -/
theorem strictConcaveOn_tetVolLine {α β γ u v w : ℝ}
    (hsum : α + β + γ = π) (htan : u + v + w = 0) (hne : ¬(u = 0 ∧ v = 0)) :
    StrictConcaveOn ℝ (tetLineDomain α β γ u v w) (tetVolLine α β γ u v w) := by
  refine strictConcaveOn_of_deriv2_neg' (convex_tetLineDomain α β γ u v w) ?_
    (fun t ht => deriv2_tetVolLine_neg hsum htan hne ht)
  intro t ht
  exact ((hasDerivAt_tetVolLine hsum htan ht).continuousAt).continuousWithinAt

end QOU.Knot.Rivin

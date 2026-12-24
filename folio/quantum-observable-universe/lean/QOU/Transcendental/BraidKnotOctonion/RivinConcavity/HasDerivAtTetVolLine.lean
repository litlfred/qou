import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.TetLineSum
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 8 of 10: `hasDerivAt_tetVolLine`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_tetVolLine
-/

namespace QOU.Knot.Rivin

open Real

/-- First derivative along the line. -/
theorem hasDerivAt_tetVolLine {α β γ u v w t : ℝ}
    (hsum : α + β + γ = π) (htan : u + v + w = 0)
    (ht : t ∈ tetLineDomain α β γ u v w) :
    HasDerivAt (tetVolLine α β γ u v w)
      (-Real.log (2 * Real.sin (α + t * u)) * u
        + -Real.log (2 * Real.sin (β + t * v)) * v
        + -Real.log (2 * Real.sin (γ + t * w)) * w) t := by
  obtain ⟨h1, h2, h3⟩ := ht
  have hs := tetLine_sum α β γ u v w t hsum htan
  have b1 : α + t * u < π := by linarith
  have b2 : β + t * v < π := by linarith
  have b3 : γ + t * w < π := by linarith
  have i1 : HasDerivAt (fun s : ℝ => α + s * u) u t := by
    simpa using ((hasDerivAt_id t).mul_const u).const_add α
  have i2 : HasDerivAt (fun s : ℝ => β + s * v) v t := by
    simpa using ((hasDerivAt_id t).mul_const v).const_add β
  have i3 : HasDerivAt (fun s : ℝ => γ + s * w) w t := by
    simpa using ((hasDerivAt_id t).mul_const w).const_add γ
  exact (((hasDerivAt_Lob h1 b1).comp t i1).add
    ((hasDerivAt_Lob h2 b2).comp t i2)).add ((hasDerivAt_Lob h3 b3).comp t i3)

end QOU.Knot.Rivin

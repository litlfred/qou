import QOU.Transcendental.MassTheory.MTower.TriangularStripReal
import QOU.MassTheory.MTower.TriangularStrip
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Core.TriangularStripRealAlgebra

/-!
# `TriangularStripReal`, step 2 of 2: `tri_family`

Split from `QOU.Transcendental.MassTheory.MTower.TriangularStripReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tri_family
-/


namespace QOU.MassTheory.MTower.KenyonChainKron

open Real


/-- **P1 + P2.** For every `y` with `0 < y` and `2y² < m²` there is an `x > 0` such that the
critical triangular weights `(a, b, d) = ((1 − xy)/(x + y), x, y)` close the faces and satisfy the
matching condition `2(b + d) = m² a` of `tri_dirichlet_eq_ladder`. Distinct `y` give distinct
diagonal conductances `d = y`: a one-parameter family. -/
theorem tri_family {m2 y : ℝ} (hm : 0 < m2) (hy : 0 < y) (hym : 2 * y ^ 2 < m2) :
    ∃ x : ℝ, 0 < x ∧ x * y < 1 ∧
      Real.arctan ((1 - x * y) / (x + y)) + Real.arctan x + Real.arctan y = π / 2 ∧
      2 * (x + y) = m2 * ((1 - x * y) / (x + y)) := by
  obtain ⟨x, ⟨hx, hcurve⟩, -⟩ := tri_curve_exists_unique hm hy.le hym
  have hxy := tri_curve_xy_lt_one hm hx hcurve
  refine ⟨x, hx, hxy, tri_angles_close hx hy hxy, ?_⟩
  exact (tri_matches_iff m2 x y (by linarith)).mpr hcurve


end QOU.MassTheory.MTower.KenyonChainKron

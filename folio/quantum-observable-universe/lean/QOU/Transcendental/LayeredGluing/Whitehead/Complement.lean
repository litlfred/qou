import QOU.Core.LayeredGluing.WhiteheadWord
import QOU.Transcendental.LayeredGluing.FoldedComplement

/-!
# LayeredGluing: the Whitehead link

* `whitehead_complement`: the four tetrahedra of the word `RLR` are the complement in the 3-sphere of the 2-bridge link with the curves of the
  slopes `(1, -1)` and `(3, 5)`. Since `(3, 5) = 3 (1, -1) + 8 (0, 1)`, this is the link `8/3`, the Whitehead link (the name is cited).

Archimedean step: T3 `whitehead_complement`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open SimplexGluing

/-- **The four tetrahedra of `RLR` are the complement of the 2-bridge link `8/3` in the 3-sphere.** -/
theorem whitehead_complement :
    ∃ s : Bridge ℝ 1 (-1) 3 5 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      Nonempty (Glue.Space (Glue.ofGluing (folded whitehead)) ℝ 2 ≃ₜ {x // ¬∃ y : Bridge ℝ 1 (-1) 3 5, y.IsLink ∧ s y = x}) := by
  have key := folded_complement (w := whitehead) ⟨0, rfl⟩ ⟨1, rfl⟩
  rw [bridgeSlope_whitehead] at key
  obtain ⟨s, h, -⟩ := key
  exact ⟨s, h⟩

end QOU.Core.LayeredGluing

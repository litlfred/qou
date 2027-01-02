import QOU.Transcendental.LayeredGluing.FoldedComplement

/-!
# LayeredGluing: the knot 8₁₁

* `eightEleven`: the word `RLRRLL`.
* `eightEleven_complement`: its folded layers, ten tetrahedra, are the complement of a knot in the 3-sphere, the 2-bridge knot with the curves of the slopes `(1, -1)` and
  `(10, 17)`.

Since `(10, 17) = 10 (1, -1) + 27 (0, 1)`, this is the 2-bridge knot `27/10`. In the tables it is called 8₁₁ (cited, KnotInfo). The word has both letters, so
`folded_hyperbolic` and `folded_volume` apply to it.

Archimedean step: T3 `eightEleven_complement`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open SimplexGluing

/-- The word of the 2-bridge knot 8₁₁: `RLRRLL`. -/
def eightEleven : Fin (4 + 1 + 1) → Bool := ![true, false, true, true, false, false]

/-- **The folded layers of `RLRRLL` triangulate the complement of the 2-bridge knot 8₁₁ in the 3-sphere.** -/
theorem eightEleven_complement :
    ∃ s : Bridge ℝ 1 (-1) 10 17 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      Nonempty (Glue.Space (Glue.ofGluing (folded eightEleven)) ℝ 2 ≃ₜ {x // ¬∃ y : Bridge ℝ 1 (-1) 10 17, y.IsLink ∧ s y = x}) ∧
      Nonempty ({x // ∃ y : Bridge ℝ 1 (-1) 10 17, y.IsLink ∧ s y = x} ≃ₜ AddCircle (4 : ℝ)) := by
  have e : bridgeSlope eightEleven = (10, 17) := by decide
  have key := folded_complement (w := eightEleven) ⟨0, rfl⟩ ⟨1, rfl⟩
  rw [e] at key
  obtain ⟨s, h, k⟩ := key
  exact ⟨s, h, k (by decide)⟩

end QOU.Core.LayeredGluing

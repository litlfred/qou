import QOU.Transcendental.LayeredGluing.FoldedLink
import QOU.Transcendental.SimplexGluing.LinkCircle

/-!
# LayeredGluing: the folded layers of a 2-bridge word triangulate the complement of its link in the 3-sphere

* `folded_complement`: let `w` be a word with both letters and `(m, n)` its slope `bridgeSlope w`. There is a homeomorphism `s` from `Bridge ℝ 1 (-1) m n` to the unit sphere
  of `ℝ⁴`, and the glued space of `folded w` is homeomorphic to the complement of the image of the link. If `m + n` is odd, this image is a closed curve.

The link is given by its two trivial tangles, as in `Word.exists_complement`: four strands `corner × [0, 1]` over the pillowcase, closed along the curves of the slope
`(1, -1)` at the bottom and `(m, n)` at the top. The number `m + n` is the determinant of the link.

Archimedean step: T3 `folded_complement`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer (the triangulation of a 2-bridge link complement).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open SimplexGluing

/-- **The folded layers of a 2-bridge word triangulate the complement of its link in the 3-sphere.** -/
theorem folded_complement {n : ℕ} {w : Fin (n + 1 + 1) → Bool} (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    ∃ s : Bridge ℝ 1 (-1) (bridgeSlope w).1 (bridgeSlope w).2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      Nonempty (Glue.Space (Glue.ofGluing (folded w)) ℝ 2 ≃ₜ
        {x // ¬∃ y : Bridge ℝ 1 (-1) (bridgeSlope w).1 (bridgeSlope w).2, y.IsLink ∧ s y = x}) ∧
      (((bridgeSlope w).1 + (bridgeSlope w).2) % 2 = 1 →
        Nonempty ({x // ∃ y : Bridge ℝ 1 (-1) (bridgeSlope w).1 (bridgeSlope w).2, y.IsLink ∧ s y = x} ≃ₜ AddCircle (4 : ℝ))) := by
  have co := isCoprime_bridgeSlope w
  obtain ⟨s, cs, cs'⟩ := exists_bridge_sphere (m₀ := 1) (n₀ := -1) isCoprime_one_left co
  let S : Bridge ℝ 1 (-1) (bridgeSlope w).1 (bridgeSlope w).2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 := ⟨s, cs, cs'⟩
  have link : ∀ y, y.IsLink ↔ ∃ y', Bridge.IsLink y' ∧ S y' = S y := fun y => ⟨fun h => ⟨y, h, rfl⟩, by rintro ⟨y', h, e⟩; rwa [← S.injective e]⟩
  refine ⟨S, ?_, fun odd => ?_⟩
  · obtain ⟨e⟩ := folded_link hR hL
    exact ⟨e.trans (S.subtype fun y => not_congr (link y))⟩
  · obtain ⟨c, cc, cc'⟩ := exists_link_circle co odd
    exact ⟨(S.subtype link).symm.trans ⟨c, cc, cc'⟩⟩

end QOU.Core.LayeredGluing

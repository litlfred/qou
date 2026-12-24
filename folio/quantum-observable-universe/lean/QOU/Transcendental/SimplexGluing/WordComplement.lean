import QOU.Transcendental.SimplexGluing.LinkCircle
import QOU.Transcendental.SimplexGluing.WordBridge

/-!
# SimplexGluing: the tetrahedra of a 2-bridge word fill the complement of a link in the 3-sphere

* `Word.slope`: the slope `(m, n)` of the word, computed by `wordSlope`. The number `m + n` is the determinant.
* `Word.exists_complement`: for every 2-bridge word, there is a homeomorphism `s` from `Bridge ℝ 1 (-1) m n` to the
  unit sphere of `ℝ⁴`, and the space glued from the tetrahedra of the collapsed triangulation, without the vertices,
  is homeomorphic to the complement of the image of the link. If `m + n` is odd, this image is a closed curve.

The link is given here by its two trivial tangles: four strands `corner × [0, 1]` over the pillowcase, closed along the
curves of slope `(1, -1)` at the bottom and `(m, n)` at the top. The slope at the top is that of the last tangle, moved
by one shear for each crossing.

Archimedean step: T3 `Word.exists_complement`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- The slope of a word whose middle crossings are `1`, …, `p`. -/
def slope (w : Word n) (p : Fin (n + 1)) : ℤ × ℤ := wordSlope w.ell (p.val - 1) (lastSlope (w.letter p))

/-- **The tetrahedra of a 2-bridge word fill the complement of a link in the 3-sphere.** -/
theorem exists_complement [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (h : w.Mixed one p) :
    ∃ s : Bridge ℝ 1 (-1) (w.slope p).1 (w.slope p).2 ≃ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      Continuous s ∧ Continuous s.symm ∧
        (∃ e : Glue.Space w.tetGlue ℝ 2 ≃ {x // ¬∃ y : Bridge ℝ 1 (-1) (w.slope p).1 (w.slope p).2, y.IsLink ∧ s y = x},
          Continuous e ∧ Continuous e.symm) ∧
        (((w.slope p).1 + (w.slope p).2) % 2 = 1 →
          ∃ c : {x // ∃ y : Bridge ℝ 1 (-1) (w.slope p).1 (w.slope p).2, y.IsLink ∧ s y = x} ≃ AddCircle (4 : ℝ),
            Continuous c ∧ Continuous c.symm) := by
  have co : IsCoprime (w.slope p).1 (w.slope p).2 := isCoprime_wordSlope _ _ (by
    unfold lastSlope
    cases w.letter p
    · exact isCoprime_one_right
    · exact isCoprime_one_left)
  obtain ⟨s, cs, cs'⟩ := exists_bridge_sphere (m₀ := 1) (n₀ := -1) isCoprime_one_left co
  have link : ∀ y, y.IsLink ↔ ∃ y', Bridge.IsLink y' ∧ s y' = s y := fun y =>
    ⟨fun h => ⟨y, h, rfl⟩, by rintro ⟨y', h, e⟩; rwa [← s.injective e]⟩
  refine ⟨s, cs, cs', ?_, fun odd => ?_⟩
  · obtain ⟨e, ce, ce'⟩ := exists_bridge h
    exact ⟨e.trans (s.subtypeEquiv fun y => not_congr (link y)),
      ((cs.comp continuous_subtype_val).subtype_mk _).comp ce,
      ce'.comp ((cs'.comp continuous_subtype_val).subtype_mk _)⟩
  · obtain ⟨c, cc, cc'⟩ := exists_link_circle co odd
    exact ⟨(s.subtypeEquiv link).symm.trans c, cc.comp ((cs'.comp continuous_subtype_val).subtype_mk _),
      ((cs.comp continuous_subtype_val).subtype_mk _).comp cc'⟩

end Word

end QOU.Core.OctahedralGluing

import QOU.Transcendental.MathlibExt.SimplexGluing.Covering
import QOU.Core.TwoBridgeSpaceGlue

/-!
# SimplexGluing: the covering space of the glued tetrahedra of a 2-bridge word, with the knot group

`Word.tetGlue` is the collapsed triangulation of a 2-bridge word. Its glued space, with the vertices of
the tetrahedra removed, has a covering space on which the group of the diagram, in Dehn's presentation,
acts freely with the fibres as orbits.

* `Word.exists_covering`: this covering space, from the universal flat cocycle of
  `Word.exists_universal`. The coordinates lie in any densely ordered commutative ring; over `ℝ` this is
  the usual space.

That the covering space is connected and simply connected, so that the fundamental group of the glued
space is the knot group, is not proved here.

Archimedean step: T3 `Word.exists_covering`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing Glue Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- **The covering space with the knot group as deck transformations.** -/
theorem exists_covering [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [DenselyOrdered R] [TopologicalSpace R] [OrderTopology R] :
    ∃ c : w.FlatCocycle (w.diagram.DehnGroup (w.O one)),
      (∀ {Γ : Type*} [Group Γ] (c' : w.FlatCocycle Γ),
        ∃! φ : w.diagram.DehnGroup (w.O one) →* Γ,
          ∃ γ : Fin (n + 1) × Fin 4 → Γ, γ (w.S one) = 1 ∧ ∀ x y f g σ,
            w.Table one p x f y g σ → c'.el x f = (γ x)⁻¹ * φ (c.el x f) * γ y) ∧
      IsCoveringMap (proj w.tetGlue (fun x f => c.el x.1 f) R 2) ∧
      (∀ x y : Space (lift w.tetGlue fun x f => c.el x.1 f) R 2,
        proj w.tetGlue (fun x f => c.el x.1 f) R 2 x = proj w.tetGlue (fun x f => c.el x.1 f) R 2 y ↔
          ∃ g : w.diagram.DehnGroup (w.O one), g • x = y) ∧
      ∀ (x : Space (lift w.tetGlue fun x f => c.el x.1 f) R 2)
        (g : w.diagram.DehnGroup (w.O one)), g • x = x → g = 1 := by
  obtain ⟨c, hc, -⟩ := exists_universal.{_, 0} h
  obtain ⟨pot, hpot⟩ := exists_isPotential_tetGlue h c
  exact ⟨c, hc, isCoveringMap_proj hpot⟩

end Word

end QOU.Core.OctahedralGluing

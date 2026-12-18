/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TriangleEdgeStar

/-!
# A disc round an inner point of a triangle lies inside it

With `tri a b c` the closed triangle on the left of `a → b → c`
(`QOU.Core.PlaneTriangle.tri`), let `z` lie strictly inside: all three side
functions are positive at `z`. Then a disc round `z` lies in the triangle, with all three
side functions still positive on it. This is the local star at an inner point of a tile of
the developed cusp link: one tile, and no edge of it near the point.

Archimedean step: T3 tri_interior_star

-- Ref: [ratcliffe] §11.2 (local finiteness at an interior point)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.PlaneTriangle

/-- **Interior star.** Round a point where all three side functions are positive there is a
disc on which they stay positive. -/
theorem tri_interior_star {a b c z : ℂ} (h1 : 0 < cross (b - a) (z - a))
    (h2 : 0 < cross (c - b) (z - b)) (h3 : 0 < cross (a - c) (z - c)) :
    ∃ r > 0, ∀ w ∈ Metric.ball z r,
      0 < cross (b - a) (w - a) ∧ 0 < cross (c - b) (w - b) ∧ 0 < cross (a - c) (w - c) := by
  have hcont : ∀ u v : ℂ, Continuous fun w : ℂ => cross u (w - v) := by
    intro u v
    unfold cross
    fun_prop
  have hopen : IsOpen {w : ℂ | 0 < cross (b - a) (w - a) ∧ 0 < cross (c - b) (w - b) ∧
      0 < cross (a - c) (w - c)} :=
    (isOpen_lt continuous_const (hcont _ _)).inter ((isOpen_lt continuous_const (hcont _ _)).inter
      (isOpen_lt continuous_const (hcont _ _)))
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hopen z ⟨h1, h2, h3⟩
  exact ⟨r, hr, fun w hw => hball hw⟩

end QOU.Archimedean.IdealPoincareGlobalStep

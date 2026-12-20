/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkTiles

/-!
# QOU.Core.CuspLinkOrient — positively oriented tiles, seen from each edge

A tile of the developed cusp link is *positively oriented* when its three vertices, in the
order `linkCorners`, turn counterclockwise: `0 < cross (b − a) (c − a)`. The cross product
`cross (b − a) (c − a)` is twice the signed area, so it is unchanged by a cyclic rotation
of the vertices (`cross_rotate`). Hence a positively oriented tile is positively oriented
seen from each of its edges, `linkEdge m k = (x, y)` followed by `k` (`linkOriented_edge`).
The three edges of the link of `m` are listed by `linkEdge_corners`. Ring arithmetic and the
combinatorics of the gluing.

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex is a Euclidean triangle)
-/

namespace QOU.Core.CuspLinkOrient

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTiles QOU.Core.PlaneTriangle

/-- The signed area does not see a cyclic rotation of the vertices. -/
theorem cross_rotate (a b c : ℂ) : cross (b - a) (c - a) = cross (c - b) (a - b) := by
  simp only [cross, Complex.sub_re, Complex.sub_im]; ring

theorem cross_rotate_pos {a b c : ℂ} (h : 0 < cross (b - a) (c - a)) :
    0 < cross (c - b) (a - b) := by
  rwa [← cross_rotate]

set_option maxRecDepth 100000 in
/-- The three edges of the link of `m`, each followed by its opposite corner. -/
theorem linkEdge_corners : ∀ m : Fin 4,
    linkEdge m (linkCorners m).2.2 = ((linkCorners m).1, (linkCorners m).2.1) ∧
    linkEdge m (linkCorners m).1 = ((linkCorners m).2.1, (linkCorners m).2.2) ∧
    linkEdge m (linkCorners m).2.1 = ((linkCorners m).2.2, (linkCorners m).1) := by
  decide

set_option maxRecDepth 100000 in
/-- The corners of the link of `m` are not `m`. -/
theorem linkCorners_ne : ∀ m : Fin 4,
    (linkCorners m).1 ≠ m ∧ (linkCorners m).2.1 ≠ m ∧ (linkCorners m).2.2 ≠ m := by
  decide

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

/-- The tile `j` is positively oriented. -/
def LinkOriented (j : LinkIdx G pair c₀) : Prop :=
  0 < cross (linkVertex W g₀ j (linkCorners j.1.1.2).2.1 -
      linkVertex W g₀ j (linkCorners j.1.1.2).1)
    (linkVertex W g₀ j (linkCorners j.1.1.2).2.2 - linkVertex W g₀ j (linkCorners j.1.1.2).1)

/-- **A positively oriented tile is positively oriented from each edge.** -/
theorem linkOriented_edge {j : LinkIdx G pair c₀} (ho : LinkOriented W g₀ j) (k : Fin 4)
    (hk : k ≠ j.1.1.2) :
    0 < cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 -
        linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
      (linkVertex W g₀ j k - linkVertex W g₀ j (linkEdge j.1.1.2 k).1) := by
  unfold LinkOriented at ho
  generalize j.1.1.2 = m at hk ho ⊢
  fin_cases m <;> fin_cases k <;> simp at hk <;> simp [linkEdge, linkCorners] at ho ⊢ <;>
    first | exact ho | exact cross_rotate_pos ho | exact cross_rotate_pos (cross_rotate_pos ho)

end QOU.Core.CuspLinkOrient

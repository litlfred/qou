/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspWalk
import QOU.Core.CuspLinkAction
import QOU.Core.PlaneTriangle

/-!
# QOU.Core.CuspLinkTiles — the tiles of the developed cusp link

Fix an ideal gluing (`G`, pairings `pair`), vertex vectors `W`, a base corner `c₀` and
`g₀ ∈ SL(2, ℂ)` that puts the cusp vertex `W c₀` at `∞`. The developed link of the cusp is
tiled by triangles, one for every cusp walk:

* `LinkIdx`: the tile indices, the pairs `(c, h)` with a cusp walk `c₀ → c` of holonomy `h`
  (`QOU.Core.CuspWalk.CuspReach`).
* `linkVertex j k`: the shadow of the vertex `k` of the developed tetrahedron
  `g₀ h · T_{c.1}`.
* `linkCorners m`: the three other vertices in positive order, `(a, b, c)` such that
  `(m, a, b, c)` is an even permutation of `(0, 1, 2, 3)`.
* `linkTile j`: the closed triangle on the three shadows.
* `linkCross j k`: the tile across the face `k` (one step of the walk).
* `linkRel y`: two tiles are glued at `y` when a chain of face crossings joins them through
  tiles that all contain `y`.

Proved here: an odd vertex map reverses the shared edge (`linkEdge_odd`); a tile is the
triangle on any of its edges and the opposite corner (`linkTile_eq_edge`); a face crossing
keeps the face's vertices (`linkVertex_cross`); `linkRel` is symmetric (`linkRel_symm`); the closed walks act on the tile
indices by left multiplication (`linkIdxSMul`, `linkIdx_one_smul`, `linkIdx_mul_smul`); and the
action moves each vertex by the conjugate holonomy (`linkVertex_smul`), so a translation
of the plane carries tiles to tiles (`mem_linkTile_translate`). Ring arithmetic only.

-- Ref: [thurston1978] Ch. 4 (the developing map of a cusp link)
-/

namespace QOU.Core.CuspLinkTiles

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkShadow
open QOU.Core.CuspLinkAction QOU.Core.PlaneTriangle

variable {n : ℕ} (G : Gluing n) (pair : Fin n → Fin 4 → SL2C) (W : Fin n × Fin 4 → ℂ × ℂ)
  (g₀ : SL2C) (c₀ : Fin n × Fin 4)

/-- The three vertices other than `m`, in positive order. -/
def linkCorners (m : Fin 4) : Fin 4 × Fin 4 × Fin 4 :=
  ![(1, 2, 3), (0, 3, 2), (3, 0, 1), (2, 1, 0)] m

/-- The edge of the link triangle of `m` opposite the corner `k`, as the pair of corners that
precede `k` in the cyclic order `linkCorners m`. -/
def linkEdge (m k : Fin 4) : Fin 4 × Fin 4 :=
  if k = (linkCorners m).2.2 then ((linkCorners m).1, (linkCorners m).2.1)
  else if k = (linkCorners m).1 then ((linkCorners m).2.1, (linkCorners m).2.2)
  else ((linkCorners m).2.2, (linkCorners m).1)

set_option maxRecDepth 100000 in
/-- **An odd vertex correspondence reverses the shared edge.** If `f` is an odd bijection of
`{0, 1, 2, 3}` (a face pairing's vertex map), the edge opposite `k` in the link of `m`,
`(x, y)`, appears in the link of `f m` opposite `f k` as `(f y, f x)`: the two link triangles
across a face crossing run their common edge in opposite directions. Checked on all maps. -/
theorem linkEdge_odd : ∀ f : Fin 4 → Fin 4, Function.Injective f → inversions f % 2 = 1 →
    ∀ m k : Fin 4, m ≠ k → linkEdge (f m) (f k) = (f (linkEdge m k).2, f (linkEdge m k).1) := by
  decide

/-- The two corners of `linkEdge m k` are the corners other than `m` and `k`. -/
theorem linkEdge_ne : ∀ m k : Fin 4, m ≠ k → (linkEdge m k).1 ≠ m ∧ (linkEdge m k).2 ≠ m ∧
    (linkEdge m k).1 ≠ k ∧ (linkEdge m k).2 ≠ k ∧ (linkEdge m k).1 ≠ (linkEdge m k).2 := by
  decide

/-- The tile indices: a corner and the holonomy of a cusp walk from `c₀` to it. -/
abbrev LinkIdx := {p : (Fin n × Fin 4) × SL2C // CuspReach G pair c₀ p.1 p.2}

variable {G pair c₀}

/-- The shadow of the vertex `k` of the developed tetrahedron of the tile `j`. -/
noncomputable def linkVertex (j : LinkIdx G pair c₀) (k : Fin 4) : ℂ :=
  shadow (linSL (g₀ * j.1.2) (W (j.1.1.1, k)))

/-- The tile `j`: the closed triangle on its three vertices in positive order. -/
noncomputable def linkTile (j : LinkIdx G pair c₀) : Set ℂ :=
  tri (linkVertex W g₀ j (linkCorners j.1.1.2).1) (linkVertex W g₀ j (linkCorners j.1.1.2).2.1)
    (linkVertex W g₀ j (linkCorners j.1.1.2).2.2)

/-- **The tile seen from an edge**: with `(x, y) = linkEdge m k`, the tile is the triangle
`x y k` (a cyclic rotation of its corner order). -/
theorem linkTile_eq_edge (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2) :
    linkTile W g₀ j = tri (linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
      (linkVertex W g₀ j (linkEdge j.1.1.2 k).2) (linkVertex W g₀ j k) := by
  unfold linkTile
  generalize j.1.1.2 = m at hk ⊢
  fin_cases m <;> fin_cases k <;> simp at hk <;>
    simp [linkEdge, linkCorners] <;> first | rfl | exact tri_rotate _ _ _ | exact (tri_rotate _ _ _).symm

/-- The tile across the face `k` of the tile `j`. -/
def linkCross (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2) : LinkIdx G pair c₀ :=
  ⟨(((G.partner j.1.1.1 k).1, G.perm j.1.1.1 k j.1.1.2), j.1.2 * (pair j.1.1.1 k)⁻¹),
    CuspReach.step k hk j.2⟩

/-- **A face crossing keeps the vertices of the face.** If the pairing of the face `k` sends
the vertex `x` to a multiple of the partner's vertex `perm x`, the tile across the face has
that vertex at the same point. -/
theorem linkVertex_cross (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2) (x : Fin 4)
    {d : ℂ} (hd : d ≠ 0) (hp : linSL (pair j.1.1.1 k) (W (j.1.1.1, x)) =
      d • W ((G.partner j.1.1.1 k).1, G.perm j.1.1.1 k x)) :
    linkVertex W g₀ (linkCross j k hk) (G.perm j.1.1.1 k x) = linkVertex W g₀ j x :=
  shadow_step g₀ j.1.2 (pair j.1.1.1 k) hd hp

/-- One face crossing between two tiles that both contain `y`. -/
def linkStep (y : ℂ) (j j' : LinkIdx G pair c₀) : Prop :=
  y ∈ linkTile W g₀ j ∧ y ∈ linkTile W g₀ j' ∧ ∃ k, ∃ hk : k ≠ j.1.1.2, j' = linkCross j k hk

/-- **Glued at `y`**: joined by face crossings through tiles that contain `y`. -/
def linkRel (y : ℂ) : LinkIdx G pair c₀ → LinkIdx G pair c₀ → Prop :=
  Relation.EqvGen (linkStep W g₀ y)

theorem linkRel_symm (y : ℂ) (j j' : LinkIdx G pair c₀) (h : linkRel W g₀ y j j') :
    linkRel W g₀ y j' j :=
  Relation.EqvGen.symm _ _ h

/-- A closed walk at `c₀` moves a tile index by left multiplication of its holonomy. -/
def linkIdxSMul {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (j : LinkIdx G pair c₀) :
    LinkIdx G pair c₀ :=
  ⟨(j.1.1, t * j.1.2), ht.mul_left j.2⟩

theorem linkIdx_one_smul (j : LinkIdx G pair c₀) : linkIdxSMul CuspReach.base j = j := by
  apply Subtype.ext; simp [linkIdxSMul]

theorem linkIdx_mul_smul {s t : SL2C} (hs : CuspReach G pair c₀ c₀ s)
    (ht : CuspReach G pair c₀ c₀ t) (j : LinkIdx G pair c₀) :
    linkIdxSMul (hs.trans ht) j = linkIdxSMul hs (linkIdxSMul ht j) := by
  apply Subtype.ext; simp [linkIdxSMul, mul_assoc]

/-- **The action moves each vertex by the conjugate holonomy.** If `g₀ t g₀⁻¹` lies in the
stabiliser of `∞` and the developed vertex is finite, the vertex of the moved tile is the
image of the old vertex under `g₀ t g₀⁻¹` acting on the link plane. -/
theorem linkVertex_smul {t : SL2C} (ht : CuspReach G pair c₀ c₀ t) (hu : g₀ * t * g₀⁻¹ ∈ upperSL)
    (j : LinkIdx G pair c₀) (k : Fin 4) (hfin : (linSL (g₀ * j.1.2) (W (j.1.1.1, k))).2 ≠ 0) :
    linkVertex W g₀ (linkIdxSMul ht j) k =
      (⟨g₀ * t * g₀⁻¹, hu⟩ : upperSL) • linkVertex W g₀ j k := by
  simp only [linkVertex, linkIdxSMul, upperSL.smul_def]
  have e : g₀ * (t * j.1.2) = (g₀ * t * g₀⁻¹) * (g₀ * j.1.2) := by group
  rw [e, linSL_mul]
  conv_lhs => rw [eq_smul_shadow hfin]
  rw [linSL_smul, shadow_smul hfin]

/-- **Translating the three vertices of a tile translates the tile.** -/
theorem mem_linkTile_translate (j j' : LinkIdx G pair c₀) (d : ℂ) (hc : j'.1.1.2 = j.1.1.2)
    (hv : ∀ k, k ≠ j.1.1.2 → linkVertex W g₀ j' k = linkVertex W g₀ j k + d) (z : ℂ) :
    z + d ∈ linkTile W g₀ j' ↔ z ∈ linkTile W g₀ j := by
  have hne : ∀ m : Fin 4, (linkCorners m).1 ≠ m ∧ (linkCorners m).2.1 ≠ m ∧
      (linkCorners m).2.2 ≠ m := by decide
  obtain ⟨h1, h2, h3⟩ := hne j.1.1.2
  simp only [linkTile, hc, hv _ h1, hv _ h2, hv _ h3]
  exact mem_tri_translate _ _ _ _ _

end QOU.Core.CuspLinkTiles

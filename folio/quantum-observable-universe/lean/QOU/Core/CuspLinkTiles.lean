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
keeps the face's vertices (`linkVertex_cross`) and can be undone (`linkCross_back`), so the tile across a face is the triangle on
the reversed edge (`linkTile_cross_eq`) and misses the points strictly inside that side of
the old tile (`not_mem_linkTile_cross`); `linkRel` is symmetric (`linkRel_symm`); the closed walks act on the tile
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

/-- The other two edges of the link of `m`: away from the edge opposite `k`, the edge
opposite `k''` runs from the end of that edge to `k`, or from `k` to its start. -/
theorem linkEdge_other : ∀ m k k'' : Fin 4, k ≠ m → k'' ≠ m → k'' ≠ k →
    linkEdge m k'' = ((linkEdge m k).2, k) ∨ linkEdge m k'' = (k, (linkEdge m k).1) := by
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

/-- The open tile `j`. -/
noncomputable def linkTileInt (j : LinkIdx G pair c₀) : Set ℂ :=
  triInt (linkVertex W g₀ j (linkCorners j.1.1.2).1)
    (linkVertex W g₀ j (linkCorners j.1.1.2).2.1) (linkVertex W g₀ j (linkCorners j.1.1.2).2.2)

theorem linkTileInt_eq_edge (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2) :
    linkTileInt W g₀ j = triInt (linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
      (linkVertex W g₀ j (linkEdge j.1.1.2 k).2) (linkVertex W g₀ j k) := by
  unfold linkTileInt
  generalize j.1.1.2 = m at hk ⊢
  fin_cases m <;> fin_cases k <;> simp at hk <;>
    simp [linkEdge, linkCorners] <;>
      first | rfl | exact triInt_rotate _ _ _ | exact (triInt_rotate _ _ _).symm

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

/-- **The tile across a face, seen from the shared edge.** Across the face `k` of `j`, whose
edge in the link is `(x, y) = linkEdge m k`, the neighbouring tile is the triangle
`y x c'`: the same two vertices in the opposite order, and its own third vertex. -/
theorem linkTile_cross_eq (hwf : G.WellFormed) (j : LinkIdx G pair c₀) (k : Fin 4)
    (hk : k ≠ j.1.1.2)
    (hpv : ∀ x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair j.1.1.1 k) (W (j.1.1.1, x)) =
      d • W ((G.partner j.1.1.1 k).1, G.perm j.1.1.1 k x)) :
    linkTile W g₀ (linkCross j k hk) =
      tri (linkVertex W g₀ j (linkEdge j.1.1.2 k).2) (linkVertex W g₀ j (linkEdge j.1.1.2 k).1)
        (linkVertex W g₀ (linkCross j k hk) (G.perm j.1.1.1 k k)) := by
  obtain ⟨-, -, -, hinv, hodd⟩ := hwf
  have hinj : Function.Injective (G.perm j.1.1.1 k) := fun a b h => by
    rw [← hinv j.1.1.1 k a, ← hinv j.1.1.1 k b, h]
  have hk' : G.perm j.1.1.1 k k ≠ (linkCross j k hk).1.1.2 := fun h => hk (hinj h)
  rw [linkTile_eq_edge W g₀ (linkCross j k hk) (G.perm j.1.1.1 k k) hk']
  have hm : (linkCross j k hk).1.1.2 = G.perm j.1.1.1 k j.1.1.2 := rfl
  rw [hm, linkEdge_odd _ hinj (hodd j.1.1.1 k) j.1.1.2 k hk.symm]
  obtain ⟨-, -, h1k, h2k, -⟩ := linkEdge_ne j.1.1.2 k hk.symm
  obtain ⟨d₁, hd₁, hp₁⟩ := hpv _ h1k
  obtain ⟨d₂, hd₂, hp₂⟩ := hpv _ h2k
  rw [linkVertex_cross W g₀ j k hk _ hd₁ hp₁, linkVertex_cross W g₀ j k hk _ hd₂ hp₂]

/-- **Seen from the tile across a face, the shared edge is reversed**: the edge of the
neighbour opposite the partner face has the vertices of the old edge, in the other order. -/
theorem linkCross_edge (hwf : G.WellFormed) (j : LinkIdx G pair c₀) (k : Fin 4)
    (hk : k ≠ j.1.1.2)
    (hpv : ∀ x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair j.1.1.1 k) (W (j.1.1.1, x)) =
      d • W ((G.partner j.1.1.1 k).1, G.perm j.1.1.1 k x)) :
    linkVertex W g₀ (linkCross j k hk) (linkEdge (linkCross j k hk).1.1.2
        (G.partner j.1.1.1 k).2).1 = linkVertex W g₀ j (linkEdge j.1.1.2 k).2 ∧
    linkVertex W g₀ (linkCross j k hk) (linkEdge (linkCross j k hk).1.1.2
        (G.partner j.1.1.1 k).2).2 = linkVertex W g₀ j (linkEdge j.1.1.2 k).1 := by
  have hwf' := hwf
  obtain ⟨-, -, hopp, hinv, hodd⟩ := hwf'
  have hinj : Function.Injective (G.perm j.1.1.1 k) := fun a b h => by
    rw [← hinv j.1.1.1 k a, ← hinv j.1.1.1 k b, h]
  have hm : (linkCross j k hk).1.1.2 = G.perm j.1.1.1 k j.1.1.2 := rfl
  rw [hm, ← hopp, linkEdge_odd _ hinj (hodd j.1.1.1 k) j.1.1.2 k hk.symm]
  obtain ⟨-, -, h1k, h2k, -⟩ := linkEdge_ne j.1.1.2 k hk.symm
  obtain ⟨d₁, hd₁, hp₁⟩ := hpv _ h1k
  obtain ⟨d₂, hd₂, hp₂⟩ := hpv _ h2k
  exact ⟨linkVertex_cross W g₀ j k hk _ hd₂ hp₂, linkVertex_cross W g₀ j k hk _ hd₁ hp₁⟩

/-- **A point strictly inside a side of a tile is not in the tile across that side.** -/
theorem not_mem_linkTile_cross (hwf : G.WellFormed) (j : LinkIdx G pair c₀) (k : Fin 4)
    (hk : k ≠ j.1.1.2)
    (hpv : ∀ x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair j.1.1.1 k) (W (j.1.1.1, x)) =
      d • W ((G.partner j.1.1.1 k).1, G.perm j.1.1.1 k x)) {z : ℂ}
    (hz : 0 < cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).2 -
      linkVertex W g₀ j (linkEdge j.1.1.2 k).1) (z - linkVertex W g₀ j (linkEdge j.1.1.2 k).1)) :
    z ∉ linkTile W g₀ (linkCross j k hk) := by
  rw [linkTile_cross_eq W g₀ hwf j k hk hpv]
  intro h
  have h1 := h.1
  set P := linkVertex W g₀ j (linkEdge j.1.1.2 k).1
  set Q := linkVertex W g₀ j (linkEdge j.1.1.2 k).2
  have e : cross (P - Q) (z - Q) = -cross (Q - P) (z - P) := by
    simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  rw [e] at h1
  linarith

/-- **Crossing back.** The tile across the partner face of the tile across `k` is `j`. -/
theorem linkCross_back (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2)
    (hk' : (G.partner j.1.1.1 k).2 ≠ (linkCross j k hk).1.1.2) :
    linkCross (linkCross j k hk) (G.partner j.1.1.1 k).2 hk' = j := by
  obtain ⟨-, hpi, -, hinv, -⟩ := hwf
  apply Subtype.ext
  obtain ⟨⟨⟨i, m⟩, h⟩, hr⟩ := j
  simp only [linkCross]
  have e := hpi i k
  have e2 : G.perm (G.partner i k).1 (G.partner i k).2 (G.perm i k m) = m := hinv i k m
  rw [hpp, inv_inv, mul_assoc, inv_mul_cancel, mul_one, e2, e]

/-- A predicate that a relation's steps respect is respected by the equivalence it generates. -/
theorem eqvGen_iff_of_step {α : Type*} {r : α → α → Prop} {P : α → Prop}
    (h : ∀ a b, r a b → (P a ↔ P b)) {a b : α} (hab : Relation.EqvGen r a b) : P a ↔ P b := by
  induction hab with
  | rel a b hr => exact h a b hr
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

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

/-- **An isolated tile is glued only to itself**: if no face crossing at `y` starts or ends
at `j`, then `j` is glued at `y` to `j` alone. -/
theorem linkRel_eq_of_isolated (y : ℂ) (j : LinkIdx G pair c₀)
    (hiso : ∀ a b, linkStep W g₀ y a b → a ≠ j ∧ b ≠ j) {k' : LinkIdx G pair c₀}
    (h : linkRel W g₀ y j k') : k' = j :=
  ((eqvGen_iff_of_step (P := fun x => x = j)
    (fun a b hab => ⟨fun ha => absurd ha (hiso a b hab).1, fun hb => absurd hb (hiso a b hab).2⟩)
    h).mp rfl)

/-- **No face crossing at an inner point of a tile.** -/
theorem linkStep_isolated_of_mem_int (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (j : LinkIdx G pair c₀) {y : ℂ} (hy : y ∈ linkTileInt W g₀ j) :
    ∀ a b, linkStep W g₀ y a b → a ≠ j ∧ b ≠ j := by
  -- the tile across any face of `j` misses `y`
  have hout : ∀ k (hk : k ≠ j.1.1.2), y ∉ linkTile W g₀ (linkCross j k hk) := by
    intro k hk
    apply not_mem_linkTile_cross W g₀ hwf j k hk (hpv j.1.1.1 k)
    rw [linkTileInt_eq_edge W g₀ j k hk] at hy
    exact hy.1
  rintro a b ⟨hya, hyb, k, hk, rfl⟩
  refine ⟨?_, ?_⟩
  · rintro rfl
    exact hout k hk hyb
  · intro hb
    have hwf' := hwf
    obtain ⟨-, -, hopp, hinv, -⟩ := hwf'
    have hinj : Function.Injective (G.perm a.1.1.1 k) := fun x z h => by
      rw [← hinv a.1.1.1 k x, ← hinv a.1.1.1 k z, h]
    have hk' : (G.partner a.1.1.1 k).2 ≠ (linkCross a k hk).1.1.2 := by
      rw [← hopp]; exact fun h => hk (hinj h)
    have hback := linkCross_back hwf hpp a k hk hk'
    subst hb
    rw [← hback] at hya
    exact hout _ _ hya

/-- **Only one neighbour can contain a point near an edge.** If `y` is strictly inside the two
sides of `j` at the corner `k` (the sides other than the edge opposite `k`), no tile across
another face of `j` contains `y`. -/
theorem not_mem_linkTile_cross_other (hwf : G.WellFormed)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (j : LinkIdx G pair c₀) (k : Fin 4) (hk : k ≠ j.1.1.2) {y : ℂ}
    (hs1 : 0 < cross (linkVertex W g₀ j k - linkVertex W g₀ j (linkEdge j.1.1.2 k).2)
      (y - linkVertex W g₀ j (linkEdge j.1.1.2 k).2))
    (hs2 : 0 < cross (linkVertex W g₀ j (linkEdge j.1.1.2 k).1 - linkVertex W g₀ j k)
      (y - linkVertex W g₀ j k))
    (k'' : Fin 4) (hk'' : k'' ≠ j.1.1.2) (hne : k'' ≠ k) :
    y ∉ linkTile W g₀ (linkCross j k'' hk'') := by
  apply not_mem_linkTile_cross W g₀ hwf j k'' hk'' (hpv j.1.1.1 k'')
  rcases linkEdge_other j.1.1.2 k k'' hk hk'' hne with h | h <;> rw [h] <;> assumption

/-- A face crossing goes both ways: the start is across a face of the end. -/
theorem linkStep_back (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {y : ℂ} {a b : LinkIdx G pair c₀} (h : linkStep W g₀ y a b) :
    ∃ k, ∃ hk : k ≠ b.1.1.2, a = linkCross b k hk := by
  obtain ⟨-, -, k, hk, rfl⟩ := h
  have hwf' := hwf
  obtain ⟨-, -, hopp, hinv, -⟩ := hwf'
  have hinj : Function.Injective (G.perm a.1.1.1 k) := fun x z h => by
    rw [← hinv a.1.1.1 k x, ← hinv a.1.1.1 k z, h]
  have hk' : (G.partner a.1.1.1 k).2 ≠ (linkCross a k hk).1.1.2 := by
    rw [← hopp]; exact fun h => hk (hinj h)
  exact ⟨_, hk', (linkCross_back hwf hpp a k hk hk').symm⟩

end QOU.Core.CuspLinkTiles

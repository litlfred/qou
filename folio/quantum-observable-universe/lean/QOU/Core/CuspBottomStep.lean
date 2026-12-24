/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspChimney

/-!
# QOU.Core.CuspBottomStep — across a link edge, the bottom faces agree

Develop the link of a cusp (`QOU.Core.CuspLinkTiles`), with every link tile positively
oriented, and give each link tile `k` a hemisphere form `B k` (`A > 0`) whose boundary circle
passes through the shadows of the three vertices of the tile other than the cusp: the bottom
face of the chimney over the tile. If a point `z` of the link plane lies in a tile and in the
tile across one of its edges, then `z` is on the line of that edge (the two triangles lie on
opposite sides of it), and both bottom circles pass through the two ends of the edge. So, at
every point `z + t j` over `z`, the two bottom forms have the same sign
(`QOU.Core.CuspChimney.chord_pos_iff`).

Along a chain of link crossings at `z` the sign of the bottom face at `z + t j` therefore never
changes (`bottom_pos_of_linkRel`): if a point lies strictly above the bottom face of one tile
of a star of the link, it lies strictly above the bottom faces of all of them. Ring and order
arithmetic.

-- Ref: [thurston1978] Ch. 4 (the developed tetrahedra round a cusp); [ratcliffe] §10.4
-/

namespace QOU.Core.CuspBottomStep

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTiles QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkOrient QOU.Core.CuspChimney QOU.Core.GeodesicHermitianForm
open QOU.Core.IdealTetSideForms

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
  (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

/-- **Across a link edge, the bottom faces have the same sign over the shared point.** -/
theorem bottom_step (hwf : G.WellFormed)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (hor : ∀ k : LinkIdx G pair c₀, LinkOriented W g₀ k)
    (B : LinkIdx G pair c₀ → HermForm ℝ) (hβ : ∀ k, Horiz (B k).β) (hA : ∀ k, 0 < (B k).A)
    (hvan : ∀ k a, a ≠ k.1.1.2 → qb (B k) (linkVertex W g₀ k a, 1) = 0)
    (k : LinkIdx G pair c₀) (f : Fin 4) (hf : f ≠ k.1.1.2) (p : Fin 3 → ℝ)
    (hz : (⟨p 0, p 1⟩ : ℂ) ∈ linkTile W g₀ k)
    (hz' : (⟨p 0, p 1⟩ : ℂ) ∈ linkTile W g₀ (linkCross k f hf)) :
    0 < (B k).eval (emb p) ↔ 0 < (B (linkCross k f hf)).eval (emb p) := by
  obtain ⟨-, -, -, hinv, -⟩ := id hwf
  have hinj : Function.Injective (G.perm k.1.1.1 f) := fun a b h => by
    rw [← hinv k.1.1.1 f a, ← hinv k.1.1.1 f b, h]
  obtain ⟨ham, hbm, haf, hbf, -⟩ := linkEdge_ne k.1.1.2 f hf.symm
  set a := (linkEdge k.1.1.2 f).1 with hadef
  set b := (linkEdge k.1.1.2 f).2 with hbdef
  set sa := linkVertex W g₀ k a
  set sb := linkVertex W g₀ k b
  set z : ℂ := ⟨p 0, p 1⟩ with hzdef
  -- `z` is on the line of the shared edge
  have h1 : 0 ≤ cross (sb - sa) (z - sa) := by
    rw [linkTile_eq_edge W g₀ k f hf] at hz; exact hz.1
  have h2 : 0 ≤ cross (sa - sb) (z - sb) := by
    rw [linkTile_cross_eq W g₀ hwf k f hf (hpv k.1.1.1 f)] at hz'; exact hz'.1
  have e : cross (sa - sb) (z - sb) = -cross (sb - sa) (z - sa) := by
    simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  have hline : cross (sb - sa) (z - sa) = 0 := by rw [e] at h2; linarith
  -- the two ends of the edge are distinct
  have hab : sa ≠ sb := by
    intro h
    have := linkOriented_edge W g₀ (hor k) f hf
    rw [← hadef, ← hbdef] at this
    change 0 < cross (sb - sa) _ at this
    rw [h, sub_self] at this
    simp [cross] at this
  -- the tile across the edge has the same two vertices
  have hva : linkVertex W g₀ (linkCross k f hf) (G.perm k.1.1.1 f a) = sa := by
    obtain ⟨d, hd, hp⟩ := hpv k.1.1.1 f a haf
    exact linkVertex_cross W g₀ k f hf a hd hp
  have hvb : linkVertex W g₀ (linkCross k f hf) (G.perm k.1.1.1 f b) = sb := by
    obtain ⟨d, hd, hp⟩ := hpv k.1.1.1 f b hbf
    exact linkVertex_cross W g₀ k f hf b hd hp
  have hcusp : (linkCross k f hf).1.1.2 = G.perm k.1.1.1 f k.1.1.2 := rfl
  have ha' := hvan (linkCross k f hf) _ (by rw [hcusp]; exact fun h => ham (hinj h))
  have hb' := hvan (linkCross k f hf) _ (by rw [hcusp]; exact fun h => hbm (hinj h))
  rw [hva] at ha'
  rw [hvb] at hb'
  exact (chord_pos_iff _ _ (hβ k) (hβ _) (hA k) (hA _) hab (hvan k a ham) (hvan k b hbm)
    ha' hb' p hline).1

/-- **Along a chain of link crossings, the sign of the bottom face does not change.** -/
theorem bottom_pos_of_linkRel (hwf : G.WellFormed)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (hor : ∀ k : LinkIdx G pair c₀, LinkOriented W g₀ k)
    (B : LinkIdx G pair c₀ → HermForm ℝ) (hβ : ∀ k, Horiz (B k).β) (hA : ∀ k, 0 < (B k).A)
    (hvan : ∀ k a, a ≠ k.1.1.2 → qb (B k) (linkVertex W g₀ k a, 1) = 0)
    (p : Fin 3 → ℝ) {k k' : LinkIdx G pair c₀} (h : linkRel W g₀ ⟨p 0, p 1⟩ k k') :
    0 < (B k).eval (emb p) ↔ 0 < (B k').eval (emb p) := by
  refine eqvGen_iff_of_step (P := fun k => 0 < (B k).eval (emb p)) ?_ h
  rintro a b ⟨ha, hb, f, hf, rfl⟩
  exact bottom_step W g₀ hwf hpv hor B hβ hA hvan a f hf p ha hb

end QOU.Core.CuspBottomStep

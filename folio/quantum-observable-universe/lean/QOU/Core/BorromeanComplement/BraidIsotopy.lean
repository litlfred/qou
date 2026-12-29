import Mathlib.Data.Fin.VecNotation
import QOU.Core.PolygonMoves.Check

/-!
# From the closed braid `(σ₀ σ₁⁻¹)³` to three rhombi

The closure of the braid `(σ₀ σ₁⁻¹)³` is a polygonal link with three components and 17 vertices on each. Multiplied by `12` its vertices are
integers (`braidPoint`). The Borromean rings are three rhombi in the coordinate planes; an affine map gives them integer vertices too
(`rhombi`), with the three rhombi around the axis of the braid.

`moves` is a list of moves of polygons that changes the first link into the second. The computation `run_moves` checks each of them.

**How the list was found.** Vertices of the closed braid are deleted as long as the triangle is free. After this few vertices are left, and they
are moved one by one to the vertices of the rhombi. The search was done by a program; the proof uses only the list.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open QOU.Core.PolygonMoves

/-- The position of the strand `p` after `s` crossings: the crossings exchange the positions `0, 1` and `1, 2` in turn. -/
def strand : ℕ → Fin 3 → Fin 3
  | 0, p => p
  | s + 1, p => if s % 2 = 0 then ![1, 0, 2] (strand s p) else ![0, 2, 1] (strand s p)

/-- The height in the crossing `s` of the strand at the position `q` before it. -/
def crossingHeight (s : ℕ) (q : Fin 3) : ℤ := if s % 2 = 0 then ![1, -1, 0] q else ![0, -1, 1] q

/-- **The vertices of the closed braid**, multiplied by `12`: two for each of the six crossings, and then the closing arc. -/
def braidPoint (p : Fin 3) (k : ℕ) : Pt :=
  let a : ℤ := 12 * (p.1 + 1)
  if k < 12 then
    if k % 2 = 0 then (6 * k, -12 * ((strand (k / 2) p).1 + 1), 0)
    else (6 * k, -6 * ((strand (k / 2) p).1 + (strand (k / 2 + 1) p).1 + 2), 12 * crossingHeight (k / 2) (strand (k / 2) p))
  else if k = 12 then (72, -a, 0) else if k = 13 then (72 + a, -a, 0) else if k = 14 then (72 + a, a, 0)
  else if k = 15 then (-a, a, 0) else if k = 16 then (-a, -a, 0) else (0, -a, 0)

/-- The edges of the closed braid. -/
def braidEdges : List Edge :=
  (List.finRange 3).flatMap fun p => (List.range 17).map fun k => (braidPoint p k, braidPoint p (k + 1))

/-- The affine map that puts the rhombi around the axis of the braid. -/
def place (v : Fin 3 → ℤ) : Pt := (36 + 24 * (v 0 - v 1), 12 * (v 0 + v 1 - 2 * v 2), -9 * (v 0 + v 1 + v 2))

/-- The sign of a Boolean. -/
def sign (s : Bool) : ℤ := bif s then 1 else -1

/-- An edge of the rhombus `i`, in the quadrant with the signs `s` and `s'`. -/
def rhombusEdge (i : Fin 3) (s s' : Bool) : Edge := 
  (place fun j => if j = i + 1 then sign s else 0, place fun j => if j = i + 2 then 4 * sign s' else 0)

/-- **The edges of the three rhombi**, in both directions. -/
def rhombi : List Edge :=
  (List.finRange 3).flatMap fun i => [true, false].flatMap fun s => [true, false].flatMap fun s' =>
    [rhombusEdge i s s', ((rhombusEdge i s s').2, (rhombusEdge i s s').1)]

/-- **The moves.** -/
def moves : List Move :=
  [.delete (-24, 24, 0) (-24, -24, 0) (6, -18, -12) (12, -12, 0) (0, -24, 0),
    .merge (30, -18, 12) (42, -30, -12) (36, -24, 0),
    .delete (48, -24, 0) (54, -18, -12) (66, -12, 0) (72, -12, 0) (60, -12, 0),
    .delete (96, 24, 0) (-24, 24, 0) (6, -18, -12) (12, -12, 0) (-24, -24, 0),
    .delete (-12, 12, 0) (-12, -12, 0) (6, -18, 12) (12, -24, 0) (0, -12, 0),
    .delete (12, -24, 0) (18, -30, -12) (30, -36, 0) (36, -36, 0) (24, -36, 0),
    .delete (84, -12, 0) (84, 12, 0) (-12, -12, 0) (6, -18, 12) (-12, 12, 0),
    .merge (18, -30, 12) (30, -18, -12) (24, -24, 0),
    .delete (96, -24, 0) (96, 24, 0) (6, -18, -12) (12, -12, 0) (-24, 24, 0),
    .delete (24, -12, 0) (30, -18, 12) (48, -36, 0) (54, -36, 0) (42, -30, -12),
    .delete (96, 24, 0) (6, -18, -12) (18, -12, 0) (24, -12, 0) (12, -12, 0),
    .merge (-36, -36, 0) (6, -36, 0) (0, -36, 0),
    .delete (96, 24, 0) (6, -18, -12) (24, -12, 0) (30, -18, 12) (18, -12, 0),
    .delete (54, -36, 0) (60, -36, 0) (72, -24, 0) (96, -24, 0) (66, -30, 12),
    .delete (-36, -36, 0) (6, -36, 0) (18, -30, 12) (30, -18, -12) (12, -36, 0),
    .delete (18, -30, -12) (30, -36, 0) (42, -30, 12) (48, -24, 0) (36, -36, 0),
    .merge (54, -18, 12) (66, -30, -12) (60, -24, 0),
    .delete (18, -30, 12) (30, -18, -12) (42, -12, 0) (48, -12, 0) (36, -12, 0),
    .delete (48, -24, 0) (54, -18, -12) (72, -12, 0) (84, -12, 0) (66, -12, 0),
    .delete (24, -12, 0) (30, -18, 12) (54, -36, 0) (60, -36, 0) (48, -36, 0),
    .delete (42, -30, 12) (48, -24, 0) (72, -12, 0) (84, -12, 0) (54, -18, -12),
    .delete (6, -18, -12) (24, -12, 0) (54, -36, 0) (60, -36, 0) (30, -18, 12),
    .delete (42, -30, 12) (48, -24, 0) (84, -12, 0) (84, 12, 0) (72, -12, 0),
    .delete (84, -12, 0) (84, 12, 0) (6, -18, 12) (12, -24, 0) (-12, -12, 0),
    .delete (108, 36, 0) (-36, 36, 0) (6, -36, 0) (18, -30, 12) (-36, -36, 0),
    .delete (42, -30, 12) (48, -24, 0) (84, 12, 0) (6, -18, 12) (84, -12, 0),
    .merge (6, -18, 12) (18, -30, -12) (12, -24, 0),
    .delete (-36, 36, 0) (6, -36, 0) (30, -18, -12) (42, -12, 0) (18, -30, 12),
    .delete (6, -18, -12) (24, -12, 0) (60, -36, 0) (72, -24, 0) (54, -36, 0),
    .delete (30, -36, 0) (42, -30, 12) (84, 12, 0) (6, -18, 12) (48, -24, 0),
    .delete (24, -12, 0) (60, -36, 0) (96, -24, 0) (96, 24, 0) (72, -24, 0),
    .delete (54, -18, 12) (66, -30, -12) (108, -36, 0) (108, 36, 0) (72, -36, 0),
    .delete (54, -18, 12) (66, -30, -12) (108, 36, 0) (-36, 36, 0) (108, -36, 0),
    .delete (6, -36, 0) (30, -18, -12) (48, -12, 0) (54, -18, 12) (42, -12, 0),
    .delete (6, -36, 0) (30, -18, -12) (54, -18, 12) (66, -30, -12) (48, -12, 0),
    .delete (6, -18, 12) (18, -30, -12) (42, -30, 12) (84, 12, 0) (30, -36, 0),
    .delete (96, -24, 0) (96, 24, 0) (24, -12, 0) (60, -36, 0) (6, -18, -12),
    .delete (54, -18, 12) (66, -30, -12) (-36, 36, 0) (6, -36, 0) (108, 36, 0),
    .insert (60, -36, 0) (96, -24, 0) (96, 24, 0) (24, -12, 0) (132, 48, -36),
    .delete (24, -12, 0) (60, -36, 0) (132, 48, -36) (96, 24, 0) (96, -24, 0),
    .insert (132, 48, -36) (96, 24, 0) (24, -12, 0) (60, -36, 0) (36, 24, 9),
    .delete (60, -36, 0) (132, 48, -36) (36, 24, 9) (24, -12, 0) (96, 24, 0),
    .insert (66, -30, -12) (-36, 36, 0) (6, -36, 0) (30, -18, -12) (-53, 44, -25),
    .delete (54, -18, 12) (66, -30, -12) (-53, 44, -25) (6, -36, 0) (-36, 36, 0),
    .insert (66, -30, -12) (-53, 44, -25) (6, -36, 0) (30, -18, -12) (-60, 48, -36),
    .delete (54, -18, 12) (66, -30, -12) (-60, 48, -36) (6, -36, 0) (-53, 44, -25),
    .insert (54, -18, 12) (66, -30, -12) (-60, 48, -36) (6, -36, 0) (62, -18, -10),
    .delete (30, -18, -12) (54, -18, 12) (62, -18, -10) (-60, 48, -36) (66, -30, -12),
    .insert (18, -30, -12) (42, -30, 12) (84, 12, 0) (6, -18, 12) (51, -21, 10),
    .delete (6, -18, 12) (18, -30, -12) (51, -21, 10) (84, 12, 0) (42, -30, 12),
    .insert (6, -36, 0) (30, -18, -12) (54, -18, 12) (62, -18, -10) (26, -15, -5),
    .delete (-60, 48, -36) (6, -36, 0) (26, -15, -5) (54, -18, 12) (30, -18, -12),
    .insert (18, -30, -12) (51, -21, 10) (84, 12, 0) (6, -18, 12) (56, -16, 10),
    .delete (6, -18, 12) (18, -30, -12) (56, -16, 10) (84, 12, 0) (51, -21, 10),
    .insert (56, -16, 10) (84, 12, 0) (6, -18, 12) (18, -30, -12) (36, 96, 36),
    .delete (18, -30, -12) (56, -16, 10) (36, 96, 36) (6, -18, 12) (84, 12, 0),
    .insert (36, 96, 36) (6, -18, 12) (18, -30, -12) (56, -16, 10) (8, -9, 6),
    .delete (56, -16, 10) (36, 96, 36) (8, -9, 6) (18, -30, -12) (6, -18, 12),
    .insert (18, -30, -12) (56, -16, 10) (36, 96, 36) (8, -9, 6) (59, -14, 12),
    .delete (8, -9, 6) (18, -30, -12) (59, -14, 12) (36, 96, 36) (56, -16, 10),
    .insert (36, 96, 36) (8, -9, 6) (18, -30, -12) (59, -14, 12) (12, 12, -9),
    .delete (59, -14, 12) (36, 96, 36) (12, 12, -9) (18, -30, -12) (8, -9, 6),
    .insert (26, -15, -5) (54, -18, 12) (62, -18, -10) (-60, 48, -36) (77, -27, 19),
    .delete (6, -36, 0) (26, -15, -5) (77, -27, 19) (62, -18, -10) (54, -18, 12),
    .insert (-60, 48, -36) (6, -36, 0) (26, -15, -5) (77, -27, 19) (-24, 18, -14),
    .delete (62, -18, -10) (-60, 48, -36) (-24, 18, -14) (26, -15, -5) (6, -36, 0),
    .insert (77, -27, 19) (62, -18, -10) (-60, 48, -36) (-24, 18, -14) (60, 12, -9),
    .delete (26, -15, -5) (77, -27, 19) (60, 12, -9) (-60, 48, -36) (62, -18, -10),
    .insert (12, 12, -9) (18, -30, -12) (59, -14, 12) (36, 96, 36) (36, -96, -36),
    .delete (36, 96, 36) (12, 12, -9) (36, -96, -36) (59, -14, 12) (18, -30, -12),
    .insert (26, -15, -5) (77, -27, 19) (60, 12, -9) (-60, 48, -36) (132, -48, 36),
    .delete (-24, 18, -14) (26, -15, -5) (132, -48, 36) (60, 12, -9) (77, -27, 19),
    .insert (24, -12, 0) (60, -36, 0) (132, 48, -36) (36, 24, 9) (43, -28, -6),
    .delete (36, 24, 9) (24, -12, 0) (43, -28, -6) (132, 48, -36) (60, -36, 0),
    .insert (36, -96, -36) (59, -14, 12) (36, 96, 36) (12, 12, -9) (60, -12, 9),
    .delete (12, 12, -9) (36, -96, -36) (60, -12, 9) (36, 96, 36) (59, -14, 12),
    .insert (24, -12, 0) (43, -28, -6) (132, 48, -36) (36, 24, 9) (36, -24, -9),
    .delete (36, 24, 9) (24, -12, 0) (36, -24, -9) (132, 48, -36) (43, -28, -6),
    .insert (36, 24, 9) (24, -12, 0) (36, -24, -9) (132, 48, -36) (-60, -48, 36),
    .delete (132, 48, -36) (36, 24, 9) (-60, -48, 36) (36, -24, -9) (24, -12, 0),
    .insert (-24, 18, -14) (26, -15, -5) (132, -48, 36) (60, 12, -9) (12, -12, 9),
    .delete (-60, 48, -36) (-24, 18, -14) (12, -12, 9) (132, -48, 36) (26, -15, -5),
    .delete (60, 12, -9) (-60, 48, -36) (12, -12, 9) (132, -48, 36) (-24, 18, -14)]

/-- **The moves are allowed, and they change the closed braid into the three rhombi.** -/
theorem run_moves : ∃ S, run braidEdges moves = some S ∧ (∀ s ∈ S, s ∈ rhombi) ∧ ∀ s ∈ rhombi, s ∈ S ∨ (s.2, s.1) ∈ S := by
  have h : ((run braidEdges moves).any fun S =>
      S.all (fun s => decide (s ∈ rhombi)) &&
        rhombi.all fun s => decide (s ∈ S ∨ (s.2, s.1) ∈ S)) = true := by decide +kernel
  obtain ⟨S, hS, h⟩ := (Option.any_eq_true _ _).1 h
  rw [Bool.and_eq_true, List.all_eq_true, List.all_eq_true] at h
  exact ⟨S, hS, fun s hs => of_decide_eq_true (h.1 s hs), fun s hs => of_decide_eq_true (h.2 s hs)⟩

end QOU.Core.BorromeanComplement

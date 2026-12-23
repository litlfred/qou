import QOU.Core.EndTiles
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU.Core.EndStrip — a band around the middle line of a folded end

The rectangles 0 and 2 of `EndTile` are two halves of a band of arcs, one arc for each `m`, `0 < m < 2`: the arc `m`
has the parameter `X`, with `X = -x` in the rectangle 0 and `X = x` in the rectangle 2. The band is continued to
`|X| ≤ 2` in the rectangles 1 and 3, by collars.

* `EndStrip X m s a b`: the point `(a, b)` of the rectangle `s` has the parameters `X`, `m`.
* `EndStrip.glue`: a point that is glued to it has the same parameters.
* `EndStrip.unique`: a point has at most one pair of parameters.
* `EndStrip.eq_or_glue`: two points with the same parameters are equal or glued.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- The point `(a, b)` of the rectangle `s` has the parameters `X`, `m` of the band. -/
def EndStrip (X m : R) (s : Fin 4) (a b : R) : Prop :=
  (s = 0 ∧ X ≤ 0 ∧ a = m ∧ b = -X) ∨ (s = 2 ∧ 0 ≤ X ∧ a = m ∧ b = X) ∨
  (s = 1 ∧ m < 1 ∧ b = 1 - m ∧ ((X ≤ -1 ∧ 4 * a = (-X - 1) * b) ∨ (1 ≤ X ∧ 4 * (1 - a) = (X - 1) * b))) ∨
  (s = 1 ∧ 1 < m ∧ a = m - 1 ∧ X ≤ -1 ∧ 4 * b = (-X - 1) * min a (1 - a)) ∨
  (s = 3 ∧ 1 < m ∧ a = m - 1 ∧ 1 ≤ X ∧ 4 * b = (X - 1) * min a (1 - a))

omit [LinearOrder R] in
/-- The gluing as a list of equations. -/
theorem endGlue_iff {s s' : Fin 4} {a b a' b' : R} : EndGlue (s, a, b) (s', a', b') ↔
    (s = 1 ∧ s' = 0 ∧ a = 0 ∧ a' = 1 - b ∧ b' = 1) ∨ (s = 1 ∧ s' = 2 ∧ a = 1 ∧ a' = 1 - b ∧ b' = 1) ∨
    (s = 1 ∧ s' = 0 ∧ b = 0 ∧ a' = 1 + a ∧ b' = 1) ∨ (s = 3 ∧ s' = 2 ∧ b = 0 ∧ a' = 1 + a ∧ b' = 1) ∨
    (s = 3 ∧ s' = 3 ∧ a = 0 ∧ a' = 1 ∧ b' = b) ∨ (s = 0 ∧ s' = 2 ∧ b = 0 ∧ a' = a ∧ b' = 0) := by
  constructor
  · intro h
    cases h with
    | left => exact .inl ⟨rfl, rfl, rfl, rfl, rfl⟩
    | right => exact .inr (.inl ⟨rfl, rfl, rfl, rfl, rfl⟩)
    | low => exact .inr (.inr (.inl ⟨rfl, rfl, rfl, rfl, rfl⟩))
    | loop => exact .inr (.inr (.inr (.inl ⟨rfl, rfl, rfl, rfl, rfl⟩)))
    | ray => exact .inr (.inr (.inr (.inr (.inl ⟨rfl, rfl, rfl, rfl, rfl⟩))))
    | mid => exact .inr (.inr (.inr (.inr (.inr ⟨rfl, rfl, rfl, rfl, rfl⟩))))
  · rintro (⟨rfl, rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl, rfl⟩)
    · exact .left _
    · exact .right _
    · exact .low _
    · exact .loop _
    · exact .ray _
    · exact .mid _

/-- The conditions of `EndTile` for the rectangles 1 and 3. -/
theorem endTile_odd {s : Fin 4} (hs : s = 1 ∨ s = 3) {a b : R} : EndTile s (a, b) ↔
    (0 ≤ a ∧ a ≤ 1) ∧ (0 ≤ b ∧ b < 1) ∧ (b = 0 → 0 < a ∧ a < 1) := by
  unfold EndTile; rw [if_pos hs]

/-- The conditions of `EndTile` for the rectangles 0 and 2. -/
theorem endTile_even {s : Fin 4} (hs : s = 0 ∨ s = 2) {a b : R} : EndTile s (a, b) ↔
    (0 < a ∧ a < 2) ∧ (0 ≤ b ∧ b ≤ 1) ∧ (a = 1 → b < 1) := by
  have h : ¬(s = 1 ∨ s = 3) := by rcases hs with rfl | rfl <;> decide
  unfold EndTile; rw [if_neg h]

variable [IsStrictOrderedRing R]

/-- A point that is glued has the same parameters. -/
theorem EndStrip.glue {X m : R} (hm : 0 < m ∧ m < 2) (hX : -2 ≤ X ∧ X ≤ 2) {s s' : Fin 4} {a b a' b' : R}
    (h : EndStrip X m s a b) (ht : EndTile s (a, b)) (ht' : EndTile s' (a', b'))
    (hg : EndGlue (s, a, b) (s', a', b') ∨ EndGlue (s', a', b') (s, a, b)) : EndStrip X m s' a' b' := by
  obtain ⟨m0, m2⟩ := hm
  obtain ⟨X2, X2'⟩ := hX
  rw [endGlue_iff, endGlue_iff] at hg
  have min0 : min 0 (1 - 0 : R) = 0 := by rw [sub_zero]; exact min_eq_left zero_le_one
  have pos : ∀ {x : R}, 0 < x → x < 1 → 0 < min x (1 - x) := fun h h' => lt_min h (sub_pos.2 h')
  have c0 : ∀ {x y : R}, 0 = x * y → 0 < y → x = 0 := fun h h' =>
    (mul_eq_zero.1 h.symm).resolve_right h'.ne'
  unfold EndStrip
  rcases h with ⟨rfl, h1, rfl, rfl⟩ | ⟨rfl, h1, rfl, rfl⟩ | ⟨rfl, h1, rfl, ⟨h2, h3⟩ | ⟨h2, h3⟩⟩ |
    ⟨rfl, h1, rfl, h2, h3⟩ | ⟨rfl, h1, rfl, h2, h3⟩
  · -- the rectangle 0
    rcases hg with (⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ | ⟨-, rfl, h4, rfl, rfl⟩) |
      (⟨rfl, -, rfl, h4, h5⟩ | ⟨-, h, -⟩ | ⟨rfl, -, rfl, h4, h5⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩)
    all_goals first | exact absurd h (by decide) | skip
    · exact .inr (.inl ⟨rfl, by linarith, rfl, by linarith⟩)
    · have := (endTile_odd (.inl rfl)).1 ht'
      have b0 : b' ≠ 0 := fun e => lt_irrefl _ (this.2.2 e).1
      have b1 := lt_of_le_of_ne this.2.1.1 b0.symm
      refine .inr (.inr (.inl ⟨rfl, by linarith, by linarith, .inl ⟨by linarith, ?_⟩⟩))
      rw [show -X - 1 = 0 by linarith]; ring
    · have := ((endTile_odd (.inl rfl)).1 ht').2.2 rfl
      refine .inr (.inr (.inr (.inl ⟨rfl, by linarith, by linarith, by linarith, ?_⟩)))
      rw [show -X - 1 = 0 by linarith]; ring
  · -- the rectangle 2
    rcases hg with (⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩) |
      (⟨-, h, -⟩ | ⟨rfl, -, rfl, h4, h5⟩ | ⟨-, h, -⟩ | ⟨rfl, -, rfl, h4, h5⟩ | ⟨-, h, -⟩ | ⟨rfl, -, rfl, h4, h5⟩)
    all_goals first | exact absurd h (by decide) | skip
    · have := (endTile_odd (.inl rfl)).1 ht'
      have b0 : b' ≠ 0 := fun e => lt_irrefl _ (this.2.2 e).2
      have b1 := lt_of_le_of_ne this.2.1.1 b0.symm
      refine .inr (.inr (.inl ⟨rfl, by linarith, by linarith, .inr ⟨by linarith, ?_⟩⟩))
      rw [show b - 1 = 0 by linarith]; ring
    · have := ((endTile_odd (.inr rfl)).1 ht').2.2 rfl
      refine .inr (.inr (.inr (.inr ⟨rfl, by linarith, by linarith, by linarith, ?_⟩)))
      rw [show b - 1 = 0 by linarith]; ring
    · exact .inl ⟨rfl, by linarith, by linarith, by linarith⟩
  · -- the left collar
    rcases hg with (⟨-, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, h4, rfl, rfl⟩ | ⟨h, -⟩ | ⟨h, -⟩ |
      ⟨h, -⟩) | (⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩)
    all_goals first | exact absurd h (by decide) | skip
    · have := c0 ((mul_zero 4).symm.trans h3) (by linarith)
      exact .inl ⟨rfl, by linarith, by ring, by linarith⟩
    · nlinarith
    · linarith
  · -- the right collar
    rcases hg with (⟨-, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, h4, rfl, rfl⟩ | ⟨h, -⟩ | ⟨h, -⟩ |
      ⟨h, -⟩) | (⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩)
    all_goals first | exact absurd h (by decide) | skip
    · nlinarith
    · have := c0 ((by ring : (0 : R) = 4 * (1 - 1)).trans h3) (by linarith)
      exact .inr (.inl ⟨rfl, by linarith, by ring, by linarith⟩)
    · linarith
  · -- the lower collar
    rcases hg with (⟨-, rfl, h4, rfl, rfl⟩ | ⟨-, rfl, h4, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl⟩ | ⟨h, -⟩ | ⟨h, -⟩ |
      ⟨h, -⟩) | (⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩)
    all_goals first | exact absurd h (by decide) | skip
    · linarith
    · linarith
    · have := c0 ((mul_zero 4).symm.trans h3) (pos (by linarith) (by linarith))
      exact .inl ⟨rfl, by linarith, by ring, by linarith⟩
  · -- the collar in the rectangle 3
    rcases hg with (⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ | ⟨-, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, h4, rfl, rfl⟩ |
      ⟨h, -⟩) | (⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨rfl, -, rfl, h4, h5⟩ | ⟨-, h, -⟩)
    all_goals first | exact absurd h (by decide) | skip
    · have := c0 ((mul_zero 4).symm.trans h3) (pos (by linarith) (by linarith))
      exact .inr (.inl ⟨rfl, by linarith, by ring, by linarith⟩)
    · linarith
    · linarith

/-- A point has at most one pair of parameters. -/
theorem EndStrip.unique {X m X' m' : R} (hm : 0 < m ∧ m < 2) (hX : -2 ≤ X ∧ X ≤ 2) (hm' : 0 < m' ∧ m' < 2)
    (hX' : -2 ≤ X' ∧ X' ≤ 2) {s : Fin 4} {a b : R} (h : EndStrip X m s a b) (h' : EndStrip X' m' s a b) :
    X = X' ∧ m = m' := by
  have c : ∀ {x y z w : R}, w = x * z → w = y * z → 0 < z → x = y := fun h1 h2 h3 =>
    mul_right_cancel₀ h3.ne' (h1.symm.trans h2)
  have pos : ∀ {x : R}, 0 < x → x < 1 → 0 < min x (1 - x) := fun h h' => lt_min h (sub_pos.2 h')
  -- The collars at the sides and the lower collar do not meet.
  have sep : ∀ {t y : R}, 0 < y → y < 1 → 0 < t → t < 1 → 4 * y ≤ min t (1 - t) → 4 * t ≤ y ∨ 4 * (1 - t) ≤ y →
      False := by
    intro t y h1 h2 h3 h4 h5 h6
    have h7 := min_le_left t (1 - t)
    have h8 := min_le_right t (1 - t)
    rcases h6 with h6 | h6 <;> linarith
  have le1 : ∀ {x y : R}, x ≤ 1 → 0 ≤ y → x * y ≤ y := fun h h' => mul_le_of_le_one_left h' h
  rcases h with ⟨rfl, h1, h2, h3⟩ | ⟨rfl, h1, h2, h3⟩ | ⟨rfl, h1, h2, h3⟩ | ⟨rfl, h1, h2, h3, h4⟩ |
    ⟨rfl, h1, h2, h3, h4⟩
  · rcases h' with ⟨-, k1, k2, k3⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩
    all_goals first | exact absurd k (by decide) | skip
    exact ⟨by linarith, by linarith⟩
  · rcases h' with ⟨k, -⟩ | ⟨-, k1, k2, k3⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩
    all_goals first | exact absurd k (by decide) | skip
    exact ⟨by linarith, by linarith⟩
  · have b0 : 0 < b := by linarith
    have b1 : b < 1 := by linarith [hm.1]
    rcases h' with ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, k3⟩ | ⟨-, k1, k2, k3, k4⟩ | ⟨k, -⟩
    all_goals first | exact absurd k (by decide) | skip
    · refine ⟨?_, by linarith⟩
      rcases h3 with ⟨h3, h4⟩ | ⟨h3, h4⟩ <;> rcases k3 with ⟨k3, k4⟩ | ⟨k3, k4⟩
      · linarith [c h4 k4 b0]
      · have := le1 (x := -X - 1) (by linarith [hX.1]) b0.le
        have := le1 (x := X' - 1) (by linarith [hX'.2]) b0.le
        linarith
      · have := le1 (x := X - 1) (by linarith [hX.2]) b0.le
        have := le1 (x := -X' - 1) (by linarith [hX'.1]) b0.le
        linarith
      · linarith [c h4 k4 b0]
    · have a0 : 0 < a := by linarith
      have a1 : a < 1 := by linarith [hm'.2]
      refine (sep b0 b1 a0 a1 (k4.trans_le (le1 (by linarith [hX'.1]) (pos a0 a1).le)) ?_).elim
      rcases h3 with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · exact .inl (h4.trans_le (le1 (by linarith [hX.1]) b0.le))
      · exact .inr (h4.trans_le (le1 (by linarith [hX.2]) b0.le))
  · have a0 : 0 < a := by linarith
    have a1 : a < 1 := by linarith [hm.2]
    rcases h' with ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, k3⟩ | ⟨-, k1, k2, k3, k4⟩ | ⟨k, -⟩
    all_goals first | exact absurd k (by decide) | skip
    · have b0 : 0 < b := by linarith
      have b1 : b < 1 := by linarith [hm'.1]
      refine (sep b0 b1 a0 a1 (h4.trans_le (le1 (by linarith [hX.1]) (pos a0 a1).le)) ?_).elim
      rcases k3 with ⟨k3, k4⟩ | ⟨k3, k4⟩
      · exact .inl (k4.trans_le (le1 (by linarith [hX'.1]) b0.le))
      · exact .inr (k4.trans_le (le1 (by linarith [hX'.2]) b0.le))
    · exact ⟨by linarith [c h4 k4 (pos a0 a1)], by linarith⟩
  · have a0 : 0 < a := by linarith
    have a1 : a < 1 := by linarith [hm.2]
    rcases h' with ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, k3, k4⟩
    all_goals first | exact absurd k (by decide) | skip
    exact ⟨by linarith [c h4 k4 (pos a0 a1)], by linarith⟩

/-- Two points with the same parameters are equal or glued. -/
theorem EndStrip.eq_or_glue {X m : R} {s s' : Fin 4} {a b a' b' : R} (h : EndStrip X m s a b)
    (h' : EndStrip X m s' a' b') (ht : EndTile s (a, b)) (ht' : EndTile s' (a', b')) :
    (s, a, b) = (s', a', b') ∨ EndGlue (s, a, b) (s', a', b') ∨ EndGlue (s', a', b') (s, a, b) := by
  have c4 : ∀ {x y : R}, 4 * x = 4 * y → x = y := fun h => by linarith
  have z : ∀ {x y w : R}, 4 * x = y * w → y = 0 → x = 0 := fun h h' => by
    rw [h', zero_mul] at h; exact (mul_eq_zero.1 h).resolve_left four_ne_zero
  rw [endGlue_iff, endGlue_iff]
  rcases h with ⟨rfl, h1, h2, h3⟩ | ⟨rfl, h1, h2, h3⟩ | ⟨rfl, h1, h2, ⟨h3, h4⟩ | ⟨h3, h4⟩⟩ | ⟨rfl, h1, h2, h3, h4⟩ |
    ⟨rfl, h1, h2, h3, h4⟩ <;>
  rcases h' with ⟨rfl, k1, k2, k3⟩ | ⟨rfl, k1, k2, k3⟩ | ⟨rfl, k1, k2, ⟨k3, k4⟩ | ⟨k3, k4⟩⟩ | ⟨rfl, k1, k2, k3, k4⟩ |
    ⟨rfl, k1, k2, k3, k4⟩
  all_goals first | (exfalso; linarith) | skip
  · exact .inl (by rw [show a = a' by linarith, show b = b' by linarith])
  · exact .inr (.inl (.inr (.inr (.inr (.inr (.inr ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))))))
  · have h5 := ((endTile_even (.inl rfl)).1 ht).2.1.2
    have h6 : a' = 0 := z k4 (by linarith)
    exact .inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))
  · have h5 := ((endTile_even (.inl rfl)).1 ht).2.1.2
    have h6 : b' = 0 := z k4 (by linarith)
    exact .inr (.inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))))
  · exact .inr (.inr (.inr (.inr (.inr (.inr (.inr ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))))))
  · exact .inl (by rw [show a = a' by linarith, show b = b' by linarith])
  · have h5 := ((endTile_even (.inr rfl)).1 ht).2.1.2
    have h6 : 1 - a' = 0 := z k4 (by linarith)
    exact .inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))
  · have h5 := ((endTile_even (.inr rfl)).1 ht).2.1.2
    have h6 : b' = 0 := z k4 (by linarith)
    exact .inr (.inr (.inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))))
  · have h5 := ((endTile_even (.inl rfl)).1 ht').2.1.2
    have h6 : a = 0 := z h4 (by linarith)
    exact .inr (.inl (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))
  · have hb : b = b' := by linarith
    subst hb
    exact .inl (by rw [c4 (h4.trans k4.symm)])
  · have h5 := ((endTile_even (.inr rfl)).1 ht').2.1.2
    have h6 : 1 - a = 0 := z h4 (by linarith)
    exact .inr (.inl (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))
  · have hb : b = b' := by linarith
    subst hb
    have := c4 (h4.trans k4.symm)
    exact .inl (by rw [show a = a' by linarith])
  · have h5 := ((endTile_even (.inl rfl)).1 ht').2.1.2
    have h6 : b = 0 := z h4 (by linarith)
    exact .inr (.inl (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩))))
  · have ha : a = a' := by linarith
    subst ha
    exact .inl (by rw [c4 (h4.trans k4.symm)])
  · have h5 := ((endTile_even (.inr rfl)).1 ht').2.1.2
    have h6 : b = 0 := z h4 (by linarith)
    exact .inr (.inl (.inr (.inr (.inr (.inl ⟨rfl, rfl, by linarith, by linarith, by linarith⟩)))))
  · have ha : a = a' := by linarith
    subst ha
    exact .inl (by rw [c4 (h4.trans k4.symm)])

end QOU.Core.SimplexGluing

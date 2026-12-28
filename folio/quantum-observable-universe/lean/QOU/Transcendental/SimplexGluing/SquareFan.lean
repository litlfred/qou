import QOU.Core.Fan
import QOU.Core.PillowSquares
import QOU.Transcendental.SimplexGluing.PillowTopology

/-!
# SimplexGluing: the pillowcase cut into strips along the lines `x + y = const`

The pillowcase is made of the two squares `[0, 1] × [0, 1]` and `[1, 2] × [0, 1]`. In each square the reflection in the diagonal through `(c, 0)` and
`(c + 1, 1)` keeps the lines `x + y = const`.

* `squareC`, `squareS`, `squareL`: over `u` there are four pairs of strips. The pair `j` is in the square with the corner `(squareC j, 0)`, on the line at
  the height `squareS j u`, and its strips have half the length `squareL j u` in the direction `x`.
* `isFan_square`: this is a surface cut into strips, in the sense of `IsFan`, and the folding of the strips is the reflection in each square.

Archimedean step: T3 `isFan_square`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- The square of a pair of strips. -/
def squareC (j : Fin 4) : ℝ := ![0, 0, 1, 1] j

/-- The line of a pair of strips. -/
def squareS (j : Fin 4) (u : ℝ) : ℝ := ![u, 2 - u, 1 - u, 1 + u] j

/-- The length of a pair of strips. -/
def squareL (j : Fin 4) (u : ℝ) : ℝ := ![u, u, 1 - u, 1 - u] j

/-- The side of a strip. -/
def squareN (b : Bool) : ℝ := if b then 1 else -1

/-- **The strips of the two squares.** -/
noncomputable def squareE (i : Fin 4 × Bool) (u X : ℝ) : Pillowcase ℝ :=
  Pillowcase.mk (squareC i.1 + (squareS i.1 u + squareN i.2 * X * squareL i.1 u) / 2, (squareS i.1 u - squareN i.2 * X * squareL i.1 u) / 2)

/-- The strips that are one corner. -/
def squareDead (i : Fin 4 × Bool) (u : ℝ) : Prop := squareL i.1 u = 0

/-- **The pillowcase is cut into strips along the lines `x + y = const`.** -/
theorem isFan_square : IsFan (fun z : Pillowcase ℝ => z.IsCorner) squareE (fun i => (i.1, !i.2)) squareDead ∧
    ∀ i, Continuous fun p : ℝ × ℝ => squareE i p.1 p.2 := by
  have four : ∀ j : Fin 4, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
  have sg : ∀ b, squareN b = 1 ∨ squareN b = -1 := fun b => by cases b <;> simp [squareN]
  have sgn : ∀ b, squareN (!b) = -squareN b := fun b => by cases b <;> simp [squareN]
  -- the facts on a pair of strips
  have dat : ∀ j u, 0 ≤ u → u ≤ 1 → (squareC j = 0 ∨ squareC j = 1) ∧ 0 ≤ squareL j u ∧ squareL j u ≤ squareS j u ∧ squareL j u ≤ 2 - squareS j u ∧
      (squareL j u = squareS j u ∨ squareL j u = 2 - squareS j u) ∧
      ∃ k : ℤ, squareC j + squareS j u = u + 2 * k ∨ squareC j + squareS j u = -u + 2 * k := by
    intro j u h0 h1
    rcases four j with rfl | rfl | rfl | rfl
    · change ((0 : ℝ) = 0 ∨ (0 : ℝ) = 1) ∧ 0 ≤ u ∧ u ≤ u ∧ u ≤ 2 - u ∧ (u = u ∨ u = 2 - u) ∧ ∃ k : ℤ, 0 + u = u + 2 * k ∨ 0 + u = -u + 2 * k
      exact ⟨.inl rfl, h0, le_rfl, by linarith, .inl rfl, 0, .inl (by push_cast; ring)⟩
    · change ((0 : ℝ) = 0 ∨ (0 : ℝ) = 1) ∧ 0 ≤ u ∧ u ≤ 2 - u ∧ u ≤ 2 - (2 - u) ∧ (u = 2 - u ∨ u = 2 - (2 - u)) ∧
        ∃ k : ℤ, 0 + (2 - u) = u + 2 * k ∨ 0 + (2 - u) = -u + 2 * k
      exact ⟨.inl rfl, h0, by linarith, by linarith, .inr (by ring), 1, .inr (by push_cast; ring)⟩
    · change ((1 : ℝ) = 0 ∨ (1 : ℝ) = 1) ∧ 0 ≤ 1 - u ∧ 1 - u ≤ 1 - u ∧ 1 - u ≤ 2 - (1 - u) ∧ (1 - u = 1 - u ∨ 1 - u = 2 - (1 - u)) ∧
        ∃ k : ℤ, 1 + (1 - u) = u + 2 * k ∨ 1 + (1 - u) = -u + 2 * k
      exact ⟨.inr rfl, by linarith, le_rfl, by linarith, .inl rfl, 1, .inr (by push_cast; ring)⟩
    · change ((1 : ℝ) = 0 ∨ (1 : ℝ) = 1) ∧ 0 ≤ 1 - u ∧ 1 - u ≤ 1 + u ∧ 1 - u ≤ 2 - (1 + u) ∧ (1 - u = 1 + u ∨ 1 - u = 2 - (1 + u)) ∧
        ∃ k : ℤ, 1 + (1 + u) = u + 2 * k ∨ 1 + (1 + u) = -u + 2 * k
      exact ⟨.inr rfl, by linarith, by linarith, by linarith, .inr (by ring), 1, .inl (by push_cast; ring)⟩
  -- the place of a point in its square
  have place : ∀ j b u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → ∃ p y : ℝ, squareE (j, b) u X = Pillowcase.mk (squareC j + p, y) ∧
      p + y = squareS j u ∧ p - y = squareN b * X * squareL j u ∧ 0 ≤ p ∧ p ≤ 1 ∧ 0 ≤ y ∧ y ≤ 1 ∧
      ((p = 0 ∨ p = 1 ∨ y = 0 ∨ y = 1) → squareL j u = 0 ∨ X = 1) := by
    intro j b u X h0 h1 x0 x1
    obtain ⟨-, l0, l1, l2, -, -⟩ := dat j u h0 h1
    have hE : squareE (j, b) u X = Pillowcase.mk (squareC j + (squareS j u + squareN b * X * squareL j u) / 2,
      (squareS j u - squareN b * X * squareL j u) / 2) := rfl
    generalize squareS j u = s at *
    generalize squareL j u = l at *
    have hX : X * l ≤ l := mul_le_of_le_one_left l0 x1
    have hX0 : 0 ≤ X * l := mul_nonneg x0 l0
    have one : l ≤ X * l → l = 0 ∨ X = 1 := fun h => by
      rcases l0.eq_or_lt with e | e
      · exact .inl e.symm
      · exact .inr (mul_right_cancel₀ e.ne' (by rw [one_mul]; exact le_antisymm hX h))
    rcases sg b with e | e <;> rw [e]
    · refine ⟨(s + 1 * X * l) / 2, (s - 1 * X * l) / 2, by rw [hE, e], by ring, by ring, by linarith, by linarith, by linarith, by linarith, ?_⟩
      rintro (h | h | h | h)
      · exact .inl (by linarith)
      · exact one (by linarith)
      · exact one (by linarith)
      · exact .inl (by linarith)
    · refine ⟨(s + -1 * X * l) / 2, (s - -1 * X * l) / 2, by rw [hE, e], by ring, by ring, by linarith, by linarith, by linarith, by linarith, ?_⟩
      rintro (h | h | h | h)
      · exact one (by linarith)
      · exact .inl (by linarith)
      · exact .inl (by linarith)
      · exact one (by linarith)
  -- the points of a strip that is one corner
  have deadp : ∀ j b u X, squareL j u = 0 → squareE (j, b) u X = Pillowcase.mk (squareC j + squareS j u / 2, squareS j u / 2) := fun j b u X h => by
    rw [squareE, h]; simp
  have int : ∀ x y : ℝ, (Pillowcase.mk (x, y)).IsCorner ↔ (∃ m : ℤ, x = m) ∧ ∃ n : ℤ, y = n := fun x y => by
    rw [Pillowcase.isCorner_mk]
    exact ⟨fun ⟨m, n, h⟩ => ⟨⟨m, congrArg Prod.fst h⟩, n, congrArg Prod.snd h⟩, fun ⟨⟨m, h⟩, n, h'⟩ => ⟨m, n, Prod.ext h h'⟩⟩
  have unit : ∀ x : ℝ, 0 ≤ x → x ≤ 1 → (∃ m : ℤ, x = m) → x = 0 ∨ x = 1 := by
    rintro x h0 h1 ⟨m, rfl⟩
    have a : 0 ≤ m := by exact_mod_cast h0
    have b : m ≤ 1 := by exact_mod_cast h1
    obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
    · exact .inl Int.cast_zero
    · exact .inr Int.cast_one
  have hC : ∀ j, ∃ m : ℤ, squareC j = m := fun j => by
    rcases four j with rfl | rfl | rfl | rfl
    · exact ⟨0, Int.cast_zero.symm⟩
    · exact ⟨0, Int.cast_zero.symm⟩
    · exact ⟨1, Int.cast_one.symm⟩
    · exact ⟨1, Int.cast_one.symm⟩
  have corner : ∀ j b u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 →
      ((squareE (j, b) u X).IsCorner ↔ squareL j u = 0 ∨ ((u = 0 ∨ u = 1) ∧ X = 1)) := by
    intro j b u X h0 h1 x0 x1
    obtain ⟨-, l0, l1, l2, l3, k, hk⟩ := dat j u h0 h1
    obtain ⟨c, hc⟩ := hC j
    constructor
    · obtain ⟨p, y, e, e1, e2, p0, p1, y0, y1, side⟩ := place j b u X h0 h1 x0 x1
      rw [e, int]
      rintro ⟨⟨m, hm⟩, n, hn⟩
      have hp := unit p p0 p1 ⟨m - c, by push_cast; linarith⟩
      rcases side (hp.elim .inl fun h => .inr (.inl h)) with h | h
      · exact .inl h
      · refine .inr ⟨unit u h0 h1 ?_, h⟩
        rcases hk with hk | hk
        · exact ⟨m + n - 2 * k, by push_cast; linarith⟩
        · exact ⟨-(m + n) + 2 * k, by push_cast; linarith⟩
    · intro h
      have hs : (∃ m : ℤ, squareS j u = m) ∨ squareL j u = 0 := by
        rcases h with h | ⟨h, -⟩
        · exact .inr h
        · obtain ⟨m, hm⟩ : ∃ m : ℤ, u = m := h.elim (fun h => ⟨0, by rw [h, Int.cast_zero]⟩) fun h => ⟨1, by rw [h, Int.cast_one]⟩
          rcases hk with hk | hk
          · exact .inl ⟨m + 2 * k - c, by push_cast; linarith⟩
          · exact .inl ⟨-m + 2 * k - c, by push_cast; linarith⟩
      by_cases hl : squareL j u = 0
      · rw [deadp j b u X hl, int]
        rcases l3 with e | e
        · exact ⟨⟨c, by linarith⟩, 0, by push_cast; linarith⟩
        · exact ⟨⟨c + 1, by push_cast; linarith⟩, 1, by push_cast; linarith⟩
      · obtain ⟨m, hm⟩ := hs.resolve_right hl
        obtain ⟨-, hX⟩ := h.resolve_left hl
        rw [squareE, int, hX]
        rcases l3 with e | e <;> rcases sg b with e' | e' <;> rw [e', e, hm, hc]
        · exact ⟨⟨c + m, by push_cast; ring⟩, 0, by push_cast; ring⟩
        · exact ⟨⟨c, by push_cast; ring⟩, m, by push_cast; ring⟩
        · exact ⟨⟨c + 1, by push_cast; ring⟩, m - 1, by push_cast; ring⟩
        · exact ⟨⟨c + m - 1, by push_cast; ring⟩, 1, by push_cast; ring⟩
  -- a strip is determined by its square, its line and its side
  have det : ∀ {j j' u} b, squareC j = squareC j' → squareS j u = squareS j' u → squareL j u = squareL j' u →
      ∀ X, squareE (j, b) u X = squareE (j', b) u X := fun b h h' h'' X => by rw [squareE, squareE, h, h', h'']
  have len : ∀ {j j' u}, 0 ≤ u → u ≤ 1 → squareS j u = squareS j' u → squareL j u = squareL j' u := fun {j j' u} h0 h1 h => by
    obtain ⟨-, a0, a1, a2, a3, -⟩ := dat j u h0 h1
    obtain ⟨-, b0, b1, b2, b3, -⟩ := dat j' u h0 h1
    rcases a3 with a3 | a3 <;> rcases b3 with b3 | b3 <;> linarith
  -- two equal points of the strips
  have eq : ∀ {j b u X j' b' u' X'}, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → 0 ≤ u' → u' ≤ 1 → 0 ≤ X' → X' ≤ 1 →
      squareE (j, b) u X = squareE (j', b') u' X' → ¬(squareE (j, b) u X).IsCorner →
        u = u' ∧ X = X' ∧ (X = 1 ∨ (squareC j = squareC j' ∧ squareS j u = squareS j' u ∧ (b = b' ∨ (X = 0 ∧ b = !b')))) := by
    intro j b u X j' b' u' X' h0 h1 x0 x1 h0' h1' x0' x1' e nc
    have nc' : ¬(squareE (j', b') u' X').IsCorner := e ▸ nc
    rw [corner _ _ _ _ h0 h1 x0 x1] at nc
    rw [corner _ _ _ _ h0' h1' x0' x1'] at nc'
    have hl := fun h => nc (.inl h)
    have hl' := fun h => nc' (.inl h)
    obtain ⟨c01, l0, l1, l2, -, k, hk⟩ := dat j u h0 h1
    obtain ⟨c01', l0', l1', l2', -, k', hk'⟩ := dat j' u' h0' h1'
    obtain ⟨p, y, f, f1, f2, p0, p1, y0, y1, side⟩ := place j b u X h0 h1 x0 x1
    obtain ⟨p', y', f', f1', f2', p0', p1', y0', y1', side'⟩ := place j' b' u' X' h0' h1' x0' x1'
    rw [f, f'] at e
    have rel := Pillowcase.mk_eq_iff.1 e
    -- the line
    have hu : u = u' := by
      have cl : ∀ {k : ℤ}, u - u' = 2 * k → u = u' := fun {k} h => by
        have a : (-1 : ℝ) < k := by linarith
        have b : (k : ℝ) < 1 := by linarith
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 1 := by exact_mod_cast b
        obtain rfl : k = 0 := by omega
        push_cast at h; linarith
      have cl' : ∀ {k : ℤ}, u + u' = 2 * k → u = u' := fun {k} h => by
        have a : (-1 : ℝ) < k := by linarith
        have b : (k : ℝ) < 2 := by linarith
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 2 := by exact_mod_cast b
        obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
        · push_cast at h; linarith
        · push_cast at h; linarith
      obtain ⟨m, n, ⟨g1, g2⟩ | ⟨g1, g2⟩⟩ := rel <;> dsimp only at g1 g2 <;> rcases hk with hk | hk <;> rcases hk' with hk' | hk'
      · exact cl (k := k' - k - m - n) (by push_cast; linarith)
      · exact cl' (k := k' - k - m - n) (by push_cast; linarith)
      · exact cl' (k := k - k' + m + n) (by push_cast; linarith)
      · exact cl (k := k - k' + m + n) (by push_cast; linarith)
      · exact cl' (k := m + n - k - k') (by push_cast; linarith)
      · exact cl (k := m + n - k - k') (by push_cast; linarith)
      · exact cl (k := k + k' - m - n) (by push_cast; linarith)
      · exact cl' (k := k + k' - m - n) (by push_cast; linarith)
    subst hu
    -- the place on the line
    have both : (p = 0 ∨ p = 1 ∨ y = 0 ∨ y = 1) → (p' = 0 ∨ p' = 1 ∨ y' = 0 ∨ y' = 1) → u = u ∧ X = X' ∧ (X = 1 ∨
        (squareC j = squareC j' ∧ squareS j u = squareS j' u ∧ (b = b' ∨ (X = 0 ∧ b = !b')))) := fun a a' => by
      have h := (side a).resolve_left hl
      have h' := (side' a').resolve_left hl'
      exact ⟨rfl, h.trans h'.symm, .inl h⟩
    have side0 : ∀ {c q : ℝ}, (c = 0 ∨ c = 1) → 0 ≤ q → q ≤ 1 → c + q = 0 ∨ c + q = 2 → q = 0 ∨ q = 1 := by
      rintro c q (rfl | rfl) q0 q1 (h | h)
      · exact .inl (by linarith)
      · exact absurd h (by linarith)
      · exact absurd h (by linarith)
      · exact .inr (by linarith)
    have bd : ∀ {c q : ℝ}, (c = 0 ∨ c = 1) → 0 ≤ q → q ≤ 1 → 0 ≤ c + q ∧ c + q ≤ 2 := by
      rintro c q (rfl | rfl) q0 q1 <;> constructor <;> linarith
    have w : ∀ {q z : ℝ}, q = 0 ∨ q = 1 → (q = 0 ∨ q = 1 ∨ z = 0 ∨ z = 1) := fun h => h.elim .inl fun h => .inr (.inl h)
    rcases PillowRel.eq_or_side rel (bd c01 p0 p1).1 (bd c01 p0 p1).2 y0 y1 (bd c01' p0' p1').1 (bd c01' p0' p1').2 y0' y1' with g | ⟨g, -⟩ | ⟨g, -⟩
    · have g1 := congrArg Prod.fst g
      have g2 := congrArg Prod.snd g
      dsimp only at g1 g2
      by_cases hc : squareC j = squareC j'
      · obtain rfl : p = p' := by linarith
        subst g2
        have hs : squareS j u = squareS j' u := f1.symm.trans f1'
        rw [f2', ← len h0 h1 hs] at f2
        have hX := mul_right_cancel₀ hl f2
        have hbb : ∀ b b' : Bool, b = b' ∨ b = !b' := by decide
        have hne := fun b => (sg b).elim (fun h => h ▸ one_ne_zero) fun h => (h ▸ neg_ne_zero.2 one_ne_zero : squareN b ≠ 0)
        rcases hbb b b' with rfl | rfl
        · exact ⟨rfl, (mul_left_cancel₀ (hne _) hX).symm, .inr ⟨hc, hs, .inl rfl⟩⟩
        · rw [sgn, neg_mul, ← mul_neg] at hX
          have := mul_left_cancel₀ (hne _) hX
          exact ⟨rfl, by linarith, .inr ⟨hc, hs, .inr ⟨by linarith, rfl⟩⟩⟩
      · have : (p = 0 ∨ p = 1) ∧ (p' = 0 ∨ p' = 1) := by
          rcases c01 with c | c <;> rcases c01' with c' | c' <;> rw [c, c'] at g1 hc
          · exact absurd rfl hc
          · exact ⟨.inr (by linarith), .inl (by linarith)⟩
          · exact ⟨.inl (by linarith), .inr (by linarith)⟩
          · exact absurd rfl hc
        exact both (w this.1) (w this.2)
    · rcases g with ⟨g, g'⟩ | ⟨g, g'⟩
      · exact both (w (side0 c01 p0 p1 (.inl g))) (w (side0 c01' p0' p1' (.inr g')))
      · exact both (w (side0 c01 p0 p1 (.inr g))) (w (side0 c01' p0' p1' (.inl g')))
    · rcases g with ⟨g, g'⟩ | ⟨g, g'⟩
      · exact both (.inr (.inr (.inl g))) (.inr (.inr (.inl g')))
      · exact both (.inr (.inr (.inr g))) (.inr (.inr (.inr g')))
  refine ⟨⟨fun i => ?_, fun z => ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · simp
  · -- every point is on a strip
    obtain ⟨x, rfl⟩ := Quot.exists_rep z
    obtain ⟨⟨x', y⟩, h, x0, x1, y0, y1⟩ := PillowRel.exists_mem_squares x
    dsimp only at x0 x1 y0 y1
    rw [show Quot.mk _ x = Pillowcase.mk (x', y) from Pillowcase.mk_eq_iff.2 h]
    -- a point of a square
    have key : ∀ j u p, 0 ≤ u → u ≤ 1 → x' = squareC j + p → p + y = squareS j u → |p - y| ≤ squareL j u →
        ∃ i u X, 0 ≤ u ∧ u ≤ 1 ∧ 0 ≤ X ∧ X ≤ 1 ∧ squareE i u X = Pillowcase.mk (x', y) := by
      intro j u p h0 h1 hx hs hl
      obtain ⟨b, hb⟩ : ∃ b, squareN b * |p - y| = p - y := by
        rcases le_total 0 (p - y) with h | h
        · exact ⟨true, by rw [abs_of_nonneg h]; simp [squareN]⟩
        · exact ⟨false, by rw [abs_of_nonpos h]; simp [squareN]⟩
      have hd : |p - y| / squareL j u * squareL j u = |p - y| := by
        by_cases h : squareL j u = 0
        · rw [h] at hl ⊢; rw [mul_zero]; exact le_antisymm (abs_nonneg _) hl
        · exact div_mul_cancel₀ _ h
      refine ⟨(j, b), u, |p - y| / squareL j u, h0, h1, div_nonneg (abs_nonneg _) ((abs_nonneg _).trans hl), div_le_one_of_le₀ hl ((abs_nonneg _).trans hl), ?_⟩
      rw [squareE, mul_assoc, hd, hb, hx, ← hs]
      exact congrArg _ (Prod.ext (by ring) (by ring))
    rcases le_total x' 1 with h1 | h1
    · rcases le_total (x' + y) 1 with h2 | h2
      · exact key 0 (x' + y) x' (by linarith) h2 (zero_add _).symm rfl (abs_le.2 ⟨by change -(x' + y) ≤ _; linarith, by change _ ≤ x' + y; linarith⟩)
      · exact key 1 (2 - (x' + y)) x' (by linarith) (by linarith) (zero_add _).symm (by change _ = 2 - (2 - (x' + y)); ring)
          (abs_le.2 ⟨by change -(2 - (x' + y)) ≤ _; linarith, by change _ ≤ 2 - (x' + y); linarith⟩)
    · rcases le_total (x' - 1 + y) 1 with h2 | h2
      · exact key 2 (1 - (x' - 1 + y)) (x' - 1) (by linarith) (by linarith) (by change _ = 1 + (x' - 1); ring) (by change _ = 1 - (1 - (x' - 1 + y)); ring)
          (abs_le.2 ⟨by change -(1 - (1 - (x' - 1 + y))) ≤ _; linarith, by change _ ≤ 1 - (1 - (x' - 1 + y)); linarith⟩)
      · exact key 3 (x' - 1 + y - 1) (x' - 1) (by linarith) (by linarith) (by change _ = 1 + (x' - 1); ring) (by change _ = 1 + (x' - 1 + y - 1); ring)
          (abs_le.2 ⟨by change -(1 - (x' - 1 + y - 1)) ≤ _; linarith, by change _ ≤ 1 - (x' - 1 + y - 1); linarith⟩)
  · rintro ⟨j, b⟩ u - -
    simp [squareE]
  · rintro ⟨j, b⟩ u X h0 h1 x0 x1
    exact corner j b u X h0 h1 x0 x1
  · rintro ⟨j, b⟩ u h
    rcases four j with rfl | rfl | rfl | rfl
    · exact .inl h
    · exact .inl h
    · exact .inr (sub_eq_zero.1 h).symm
    · exact .inr (sub_eq_zero.1 h).symm
  · rintro ⟨j, b⟩ ⟨j', b'⟩ u h0 h1 h X x0 x1
    by_cases c : (squareE (j, b) u 0).IsCorner
    · have hl := ((corner _ _ _ _ h0 h1 le_rfl zero_le_one).1 c).resolve_right fun h => zero_ne_one h.2
      have c' := h 0 le_rfl zero_le_one ▸ c
      have hl' := ((corner _ _ _ _ h0 h1 le_rfl zero_le_one).1 c').resolve_right fun h => zero_ne_one h.2
      have := h 0 le_rfl zero_le_one
      rw [deadp _ _ _ _ hl, deadp _ _ _ _ hl'] at this ⊢
      exact this
    · obtain ⟨-, -, h2⟩ := eq h0 h1 (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num) h0 h1 (by norm_num) (by norm_num) (h (1 / 2) (by norm_num) (by norm_num))
        fun c' => c ((corner _ _ _ _ h0 h1 le_rfl zero_le_one).2 (.inl (((corner _ _ _ _ h0 h1 (by norm_num) (by norm_num)).1 c').resolve_right fun h => by
          norm_num at h)))
      rcases h2 with h2 | ⟨h2, h3, h4 | ⟨h4, -⟩⟩
      · norm_num at h2
      · subst h4
        exact det _ h2 h3 (len h0 h1 h3) X
      · norm_num at h4
  · rintro ⟨j, b⟩ u X ⟨j', b'⟩ u' X' h0 h1 x0 x1 h0' h1' x0' x1' e nc
    obtain ⟨rfl, hX, h⟩ := eq h0 h1 x0 x1 h0' h1' x0' x1' e nc
    refine ⟨rfl, hX, h.imp id ?_⟩
    rintro ⟨h2, h3, rfl | ⟨h4, rfl⟩⟩
    · exact .inl fun X _ _ => det _ h2 h3 (len h0 h1 h3) X
    · exact .inr ⟨h4, fun X _ _ => det _ h2 h3 (len h0 h1 h3) X⟩
  · rintro ⟨j, b⟩
    have c1 : Continuous fun p : ℝ × ℝ => p.1 := continuous_fst
    have hs : Continuous fun p : ℝ × ℝ => squareS j p.1 := by
      rcases four j with rfl | rfl | rfl | rfl
      exacts [c1, continuous_const.sub c1, continuous_const.sub c1, continuous_const.add c1]
    have hl : Continuous fun p : ℝ × ℝ => squareL j p.1 := by
      rcases four j with rfl | rfl | rfl | rfl
      exacts [c1, c1, continuous_const.sub c1, continuous_const.sub c1]
    have hm := (continuous_const (y := squareN b)).mul continuous_snd |>.mul hl
    exact pillow_topology.1.comp ((continuous_const.add ((hs.add hm).div_const 2)).prodMk ((hs.sub hm).div_const 2))

end QOU.Core.SimplexGluing

import QOU.Core.Fan
import QOU.Transcendental.SimplexGluing.PillowTopology
import Mathlib.Topology.Order.IntermediateValue

/-!
# SimplexGluing: the pillowcase cut into strips along the lines `2 x + y = const`

* `stripC`, `stripW`, `stripX`: over `u` there are three pairs of strips, on the lines `2 x + y = u`, `2 - u`, `2 + u`.
  Their places on these lines are given by `stripX`. The pairs fill the intervals `[0, u]`, `[0, 1]`, `[u, 1]`.
* `isFan_pillow`: this is a surface cut into strips, in the sense of `IsFan`. The three pairs of one curve follow each
  other in a circle.

Archimedean step: T3 `isFan_pillow`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- The line of a strip. -/
def stripC (j : Fin 3) (u : ℝ) : ℝ := ![u, 2 - u, 2 + u] j

/-- The place in a strip of the first kind, by its second coordinate. -/
noncomputable def stripW (j : Fin 3) (u X : ℝ) : ℝ := (1 - X) * (stripC j u / 3) + X * ![-u, -u, u] j

/-- The place of the partner of a point on the same line. -/
noncomputable def partner (c w : ℝ) : ℝ := (1 - |c - 2 * max w 0 - 1| + 5 * max w 0 + min w 0) / 6

/-- The place in a strip, by its first coordinate. -/
noncomputable def stripX (i : Fin 3 × Bool) (u X : ℝ) : ℝ :=
  if i.2 then (stripC i.1 u - stripW i.1 u X) / 2 else partner (stripC i.1 u) (stripW i.1 u X)

/-- **The strips of the pillowcase.** -/
noncomputable def stripE (i : Fin 3 × Bool) (u X : ℝ) : Pillowcase ℝ :=
  Pillowcase.mk (stripX i u X, stripC i.1 u - 2 * stripX i u X)

/-- The strips that are one corner. -/
def stripDead (i : Fin 3 × Bool) (u : ℝ) : Prop := (i.1 = 0 ∧ u = 0) ∨ (i.1 = 2 ∧ u = 1)

set_option maxHeartbeats 1600000 in
/-- **The pillowcase is cut into strips.** -/
theorem isFan_pillow : IsFan (fun z : Pillowcase ℝ => z.IsCorner) stripE (fun i => (i.1, !i.2)) stripDead ∧
    (∀ i, Continuous fun p : ℝ × ℝ => stripE i p.1 p.2) ∧
      ∀ u, 0 ≤ u → u ≤ 1 → stripE (0, false) u 1 = stripE (1, false) u 1 ∧ stripE (1, true) u 1 = stripE (2, true) u 1 ∧
        stripE (2, false) u 1 = stripE (0, true) u 1 := by
  have three : ∀ j : Fin 3, j = 0 ∨ j = 1 ∨ j = 2 := by decide
  -- The partner moves along the line.
  have pm : ∀ c w w' : ℝ, w < w' → partner c w < partner c w' := by
    intro c w w' h
    unfold partner
    have h4 : max w 0 ≤ max w' 0 := max_le_max h.le le_rfl
    have : |c - 2 * max w' 0 - 1| ≤ |c - 2 * max w 0 - 1| + 2 * (max w' 0 - max w 0) := by
      rcases abs_cases (c - 2 * max w' 0 - 1) with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e]
      · linarith [le_abs_self (c - 2 * max w 0 - 1)]
      · linarith [neg_abs_le (c - 2 * max w 0 - 1)]
    have h1 := max_add_min w 0
    have h2 := max_add_min w' 0
    have h3 : min w 0 ≤ min w' 0 := min_le_min h.le le_rfl
    rcases h4.eq_or_lt with h5 | h5 <;> linarith
  have w0 : ∀ j u, stripW j u 0 = stripC j u / 3 := fun j u => by unfold stripW; ring
  have w1 : ∀ j u, stripW j u 1 = ![-u, -u, u] j := fun j u => by unfold stripW; ring
  -- Both strips of a pair start at the same point.
  have x0 : ∀ j s u, 0 ≤ u → u ≤ 1 → stripX (j, s) u 0 = stripC j u / 3 := by
    intro j s u h0 h1
    have hc : 0 ≤ stripC j u ∧ stripC j u ≤ 3 := by
      rcases three j with rfl | rfl | rfl
      · exact ⟨h0, by change u ≤ 3; linarith⟩
      · change 0 ≤ 2 - u ∧ 2 - u ≤ 3; constructor <;> linarith
      · change 0 ≤ 2 + u ∧ 2 + u ≤ 3; constructor <;> linarith
    cases s
    · change partner _ _ = _
      rw [w0]
      unfold partner
      rw [max_eq_left (by linarith), min_eq_right (by linarith), abs_of_nonpos (by linarith)]
      ring
    · change (_ - stripW j u 0) / 2 = _
      rw [w0]; ring
  -- The ends of the strips.
  have xf : ∀ j u, 0 ≤ u → u ≤ 1 → stripX (j, false) u 1 = ![0, 0, u] j := by
    intro j u h0 h1
    change partner _ _ = _
    rw [w1]
    unfold partner
    rcases three j with rfl | rfl | rfl
    · change (1 - |u - 2 * max (-u) 0 - 1| + 5 * max (-u) 0 + min (-u) 0) / 6 = 0
      rw [max_eq_right (by linarith), min_eq_left (by linarith), abs_of_nonpos (by linarith)]; ring
    · change (1 - |2 - u - 2 * max (-u) 0 - 1| + 5 * max (-u) 0 + min (-u) 0) / 6 = 0
      rw [max_eq_right (by linarith), min_eq_left (by linarith), abs_of_nonneg (by linarith)]; ring
    · change (1 - |2 + u - 2 * max u 0 - 1| + 5 * max u 0 + min u 0) / 6 = u
      rw [max_eq_left h0, min_eq_right h0, abs_of_nonneg (by linarith)]; ring
  have xt : ∀ j u, stripX (j, true) u 1 = ![u, 1, 1] j := by
    intro j u
    change (_ - stripW j u 1) / 2 = _
    rw [w1]
    rcases three j with rfl | rfl | rfl
    · change (u - -u) / 2 = u; ring
    · change (2 - u - -u) / 2 = 1; ring
    · change (2 + u - u) / 2 = 1; ring
  -- Along a strip the place moves strictly, unless the strip is one corner.
  have gap : ∀ i : Fin 3 × Bool, ∀ u, 0 ≤ u → u ≤ 1 → ![-u, -u, u] i.1 ≤ stripC i.1 u / 3 ∧
      (¬stripDead i u → ![-u, -u, u] i.1 < stripC i.1 u / 3) := by
    rintro ⟨j, s⟩ u h0 h1
    rcases three j with rfl | rfl | rfl
    · refine ⟨by change -u ≤ u / 3; linarith, fun h => ?_⟩
      have : u ≠ 0 := fun e => h (.inl ⟨rfl, e⟩)
      have := lt_of_le_of_ne h0 this.symm
      change -u < u / 3; linarith
    · exact ⟨by change -u ≤ (2 - u) / 3; linarith, fun _ => by change -u < (2 - u) / 3; linarith⟩
    · refine ⟨by change u ≤ (2 + u) / 3; linarith, fun h => ?_⟩
      have : u ≠ 1 := fun e => h (.inr ⟨rfl, e⟩)
      have := lt_of_le_of_ne h1 this
      change u < (2 + u) / 3; linarith
  have wm : ∀ (i : Fin 3 × Bool) u X X', 0 ≤ u → u ≤ 1 → ¬stripDead i u → X < X' →
      stripW i.1 u X' < stripW i.1 u X := by
    intro i u X X' h0 h1 d h
    have := (gap i u h0 h1).2 d
    unfold stripW
    nlinarith
  have mt : ∀ j u X X', 0 ≤ u → u ≤ 1 → ¬stripDead (j, true) u → X < X' →
      stripX (j, true) u X < stripX (j, true) u X' := fun j u X X' h0 h1 d h => by
    have := wm _ u X X' h0 h1 d h
    change (_ - stripW j u X) / 2 < (_ - stripW j u X') / 2
    dsimp only at this
    linarith
  have mf : ∀ j u X X', 0 ≤ u → u ≤ 1 → ¬stripDead (j, false) u → X < X' →
      stripX (j, false) u X' < stripX (j, false) u X := fun j u X X' h0 h1 d h => pm _ _ _ (wm _ u X X' h0 h1 d h)
  have wr : ∀ j u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 →
      ![-u, -u, u] j ≤ stripW j u X ∧ stripW j u X ≤ stripC j u / 3 := fun j u X h0 h1 a b => by
    have := (gap (j, true) u h0 h1).1
    dsimp only at this
    unfold stripW
    constructor <;> nlinarith
  have pm' : ∀ {c w w' : ℝ}, w ≤ w' → partner c w ≤ partner c w' := fun {c w w'} h =>
    h.eq_or_lt.elim (fun e => e ▸ le_rfl) fun h => (pm _ _ _ h).le
  -- The bounds of a strip.
  have rt : ∀ j u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 →
      stripC j u / 3 ≤ stripX (j, true) u X ∧ stripX (j, true) u X ≤ ![u, 1, 1] j := fun j u X h0 h1 a b => by
    obtain ⟨h2, h3⟩ := wr j u X h0 h1 a b
    have e0 := x0 j true u h0 h1
    have e1 := xt j u
    rw [← e0, ← e1]
    change (_ - stripW j u 0) / 2 ≤ (_ - stripW j u X) / 2 ∧ (_ - stripW j u X) / 2 ≤ (_ - stripW j u 1) / 2
    rw [w0, w1]
    constructor <;> linarith
  have rf : ∀ j u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 →
      ![0, 0, u] j ≤ stripX (j, false) u X ∧ stripX (j, false) u X ≤ stripC j u / 3 := fun j u X h0 h1 a b => by
    obtain ⟨h2, h3⟩ := wr j u X h0 h1 a b
    rw [← x0 j false u h0 h1, ← xf j u h0 h1]
    refine ⟨pm' ?_, pm' ?_⟩
    · rw [w1]; exact h2
    · rw [w0]; exact h3
  have pq : ∀ (i : Fin 3 × Bool) u, 0 ≤ u → u ≤ 1 →
      (![0, 0, u] i.1 ≤ stripC i.1 u / 3 ∧ stripC i.1 u / 3 ≤ ![u, 1, 1] i.1) ∧
      (¬stripDead i u → ![0, 0, u] i.1 < stripC i.1 u / 3 ∧ stripC i.1 u / 3 < ![u, 1, 1] i.1) := by
    rintro ⟨j, s⟩ u h0 h1
    rcases three j with rfl | rfl | rfl
    · refine ⟨by change 0 ≤ u / 3 ∧ u / 3 ≤ u; constructor <;> linarith, fun h => ?_⟩
      have : u ≠ 0 := fun e => h (.inl ⟨rfl, e⟩)
      have := lt_of_le_of_ne h0 this.symm
      change 0 < u / 3 ∧ u / 3 < u; constructor <;> linarith
    · refine ⟨by change 0 ≤ (2 - u) / 3 ∧ (2 - u) / 3 ≤ 1; constructor <;> linarith, fun h => ?_⟩
      change 0 < (2 - u) / 3 ∧ (2 - u) / 3 < 1; constructor <;> linarith
    · refine ⟨by change u ≤ (2 + u) / 3 ∧ (2 + u) / 3 ≤ 1; constructor <;> linarith, fun h => ?_⟩
      have : u ≠ 1 := fun e => h (.inr ⟨rfl, e⟩)
      have := lt_of_le_of_ne h1 this
      change u < (2 + u) / 3 ∧ (2 + u) / 3 < 1; constructor <;> linarith
  have rx : ∀ (i : Fin 3 × Bool) u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 →
      ![0, 0, u] i.1 ≤ stripX i u X ∧ stripX i u X ≤ ![u, 1, 1] i.1 := by
    rintro ⟨j, s⟩ u X h0 h1 a b
    obtain ⟨⟨g1, g2⟩, -⟩ := pq (j, s) u h0 h1
    cases s
    · obtain ⟨h2, h3⟩ := rf j u X h0 h1 a b; exact ⟨h2, h3.trans g2⟩
    · obtain ⟨h2, h3⟩ := rt j u X h0 h1 a b; exact ⟨g1.trans h2, h3⟩
  have r01 : ∀ (i : Fin 3 × Bool) u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → 0 ≤ stripX i u X ∧ stripX i u X ≤ 1 := by
    rintro ⟨j, s⟩ u X h0 h1 a b
    obtain ⟨h2, h3⟩ := rx (j, s) u X h0 h1 a b
    rcases three j with rfl | rfl | rfl
    · exact ⟨h2, h3.trans h1⟩
    · exact ⟨h2, h3⟩
    · exact ⟨h0.trans h2, h3⟩
  -- The place determines the parameter.
  have inj : ∀ j s s' u X X', 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → 0 ≤ X' → X' ≤ 1 → ¬stripDead (j, true) u →
      stripX (j, s) u X = stripX (j, s') u X' → X = X' ∧ (s = s' ∨ X = 0) := by
    intro j s s' u X X' h0 h1 a b a' b' d e
    have two : ∀ X X', 0 ≤ X → X ≤ 1 → 0 ≤ X' → X' ≤ 1 → stripX (j, true) u X = stripX (j, false) u X' →
        X = X' ∧ X = 0 := by
      intro X X' a b a' b' e
      have h2 := (rt j u X h0 h1 a b).1
      have h3 := (rf j u X' h0 h1 a' b').2
      have e1 := x0 j true u h0 h1
      have e2 := x0 j false u h0 h1
      have hX : X = 0 := by
        by_contra hn
        have := mt j u 0 X h0 h1 d (lt_of_le_of_ne a (Ne.symm hn))
        linarith
      have hX' : X' = 0 := by
        by_contra hn
        have := mf j u 0 X' h0 h1 d (lt_of_le_of_ne a' (Ne.symm hn))
        linarith
      exact ⟨hX.trans hX'.symm, hX⟩
    cases s <;> cases s'
    · refine ⟨?_, .inl rfl⟩
      rcases lt_trichotomy X X' with h | h | h
      · exact absurd e (mf j u _ _ h0 h1 d h).ne'
      · exact h
      · exact absurd e (mf j u _ _ h0 h1 d h).ne
    · obtain ⟨h, h'⟩ := two _ _ a' b' a b e.symm
      exact ⟨h.symm, .inr (h ▸ h')⟩
    · obtain ⟨h, h'⟩ := two _ _ a b a' b' e
      exact ⟨h, .inr h'⟩
    · refine ⟨?_, .inl rfl⟩
      rcases lt_trichotomy X X' with h | h | h
      · exact absurd e (mt j u _ _ h0 h1 d h).ne
      · exact h
      · exact absurd e (mt j u _ _ h0 h1 d h).ne'
  have lo : ∀ j s u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → ¬stripDead (j, true) u →
      stripX (j, s) u X = ![0, 0, u] j → X = 1 := by
    intro j s u X h0 h1 a b d e
    obtain ⟨h, h' | h'⟩ := inj j s false u X 1 h0 h1 a b zero_le_one le_rfl d (e.trans (xf j u h0 h1).symm)
    · exact h
    · exact h
  have hi : ∀ j s u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → ¬stripDead (j, true) u →
      stripX (j, s) u X = ![u, 1, 1] j → X = 1 := fun j s u X h0 h1 a b d e =>
    (inj j s true u X 1 h0 h1 a b zero_le_one le_rfl d (e.trans (xt j u).symm)).1
  -- Integral points are corners.
  have cor : ∀ (i : Fin 3 × Bool) u X (m n : ℤ), stripX i u X = m → stripC i.1 u = n → (stripE i u X).IsCorner :=
    fun i u X m n h1 h2 => ⟨m, n - 2 * m, by unfold stripE; rw [h1, h2]; push_cast; rfl⟩
  have dc : ∀ (i : Fin 3 × Bool) u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → stripDead i u → (stripE i u X).IsCorner := by
    rintro ⟨j, s⟩ u X h0 h1 a b (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · obtain ⟨h2, h3⟩ := rx (0, s) 0 X h0 h1 a b
      exact cor _ _ _ 0 0 (by push_cast; exact le_antisymm h3 h2) (by push_cast; rfl)
    · obtain ⟨h2, h3⟩ := rx (2, s) 1 X h0 h1 a b
      exact cor _ _ _ 1 3 (by push_cast; exact le_antisymm h3 h2) (by change (2 : ℝ) + 1 = _; norm_num)
  have dead' : ∀ {j s s' u}, stripDead (j, s) u → stripDead (j, s') u := fun h => h
  -- Which strips agree.
  let S : Fin 3 × Bool → Fin 3 × Bool → ℝ → Prop := fun i i' u => i.2 = i'.2 ∧
    (i.1 = i'.1 ∨ (u = 1 ∧ (i.1 = 0 ∧ i'.1 = 1 ∨ i.1 = 1 ∧ i'.1 = 0)) ∨
      (u = 0 ∧ (i.1 = 1 ∧ i'.1 = 2 ∨ i.1 = 2 ∧ i'.1 = 1)))
  have s1 : ∀ s X, stripX (0, s) 1 X = stripX (1, s) 1 X := fun s X => by
    have a : stripC 0 1 = stripC 1 1 := by change (1 : ℝ) = 2 - 1; norm_num
    have b : stripW 0 1 X = stripW 1 1 X := by unfold stripW; rw [a]; rfl
    unfold stripX; dsimp only; rw [a, b]
  have s0 : ∀ s X, stripX (1, s) 0 X = stripX (2, s) 0 X := fun s X => by
    have a : stripC 1 0 = stripC 2 0 := by change (2 : ℝ) - 0 = 2 + 0; norm_num
    have b : stripW 1 0 X = stripW 2 0 X := by
      unfold stripW; rw [a]; change _ + X * -0 = _ + X * 0; rw [neg_zero]
    unfold stripX; dsimp only; rw [a, b]
  have SS : ∀ i i' u, S i i' u → SameStrip stripE i i' u := by
    rintro ⟨j, s⟩ ⟨j', s'⟩ u ⟨hs, h⟩ X - -
    dsimp only at hs h
    subst hs
    have a : stripC 0 1 = stripC 1 1 := by change (1 : ℝ) = 2 - 1; norm_num
    have b : stripC 1 0 = stripC 2 0 := by change (2 : ℝ) - 0 = 2 + 0; norm_num
    rcases h with rfl | ⟨rfl, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨rfl, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
    · rfl
    · unfold stripE; dsimp only; rw [s1, a]
    · unfold stripE; dsimp only; rw [s1, a]
    · unfold stripE; dsimp only; rw [s0, b]
    · unfold stripE; dsimp only; rw [s0, b]
  -- The points over one point.
  have core : ∀ {i i' : Fin 3 × Bool} {u X u' X'}, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → 0 ≤ u' → u' ≤ 1 → 0 ≤ X' → X' ≤ 1 →
      stripE i u X = stripE i' u' X' → ¬(stripE i u X).IsCorner →
        u = u' ∧ X = X' ∧ (X = 1 ∨ S i i' u ∨ (X = 0 ∧ S i (i'.1, !i'.2) u)) := by
    intro i i' u X u' X' h0 h1 a b h0' h1' a' b' e nc
    have nc' : ¬(stripE i' u' X').IsCorner := by rwa [← e]
    have d : ¬stripDead i u := fun h => nc (dc _ _ _ h0 h1 a b h)
    have d' : ¬stripDead i' u' := fun h => nc' (dc _ _ _ h0' h1' a' b' h)
    obtain ⟨r0, r1⟩ := r01 i u X h0 h1 a b
    obtain ⟨r0', r1'⟩ := r01 i' u' X' h0' h1' a' b'
    obtain ⟨j, s⟩ := i
    obtain ⟨j', s'⟩ := i'
    have cast : ∀ {p q : ℤ}, (p : ℝ) < q → p < q := fun h => Int.cast_lt.1 h
    -- Two strips on one line.
    have line : ∀ {s'}, u = u' → stripX (j, s) u X = stripX (j, s') u X' → ∀ {j'}, S (j, s') (j', s') u →
        u = u' ∧ X = X' ∧ (X = 1 ∨ S (j, s) (j', s') u ∨ (X = 0 ∧ S (j, s) (j', !s') u)) := by
      rintro s' rfl ex j' ⟨-, hS⟩
      obtain ⟨rfl, h⟩ := inj j s s' u X X' h0 h1 a b a' b' d ex
      refine ⟨rfl, rfl, .inr ?_⟩
      by_cases hs : s = s'
      · exact .inl ⟨hs, hS⟩
      · exact .inr ⟨h.resolve_left hs, by cases s <;> cases s' <;> first | rfl | exact absurd rfl hs, hS⟩
    have fin1 : u = u' → X = 1 → X' = 1 → u = u' ∧ X = X' ∧ (X = 1 ∨ S (j, s) (j', s') u ∨
        (X = 0 ∧ S (j, s) (j', !s') u)) := fun e1 e2 e3 => ⟨e1, e2.trans e3.symm, .inl e2⟩
    obtain ⟨m, n, ⟨k1, k2⟩ | ⟨k1, k2⟩⟩ := Pillowcase.mk_eq_iff.1 e
    · dsimp only at k1 k2
      have hm : m = 0 := by
        have h2 : m < 1 := cast (by push_cast; linarith)
        have h3 : -1 < m := cast (by push_cast; linarith)
        omega
      subst hm
      have ex : stripX (j', s') u' X' = stripX (j, s) u X := by rw [k1]; push_cast; ring
      rw [ex] at k2
      have k3 : stripC j' u' = stripC j u + 2 * n := by linarith
      have ex := ex.symm
      rcases three j with rfl | rfl | rfl <;> rcases three j' with rfl | rfl | rfl
      · change u' = u + 2 * n at k3
        have h2 : n < 1 := cast (by push_cast; linarith)
        have h3 : -1 < n := cast (by push_cast; linarith)
        obtain rfl : n = 0 := by omega
        obtain rfl : u = u' := by push_cast at k3; linarith
        exact line rfl ex ⟨rfl, .inl rfl⟩
      · change 2 - u' = u + 2 * n at k3
        have h2 : n < 2 := cast (by push_cast; linarith)
        have h3 : -1 < n := cast (by push_cast; linarith)
        obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
        · push_cast at k3
          obtain rfl : u = 1 := by linarith
          obtain rfl : u' = 1 := by linarith
          exact line rfl (ex.trans (s1 _ _).symm) ⟨rfl, .inr (.inl ⟨rfl, .inl ⟨rfl, rfl⟩⟩)⟩
        · push_cast at k3
          exact absurd (.inl ⟨rfl, by linarith⟩) d
      · change 2 + u' = u + 2 * n at k3
        have h2 : n < 2 := cast (by push_cast; linarith)
        have h3 : 0 < n := cast (by push_cast; linarith)
        obtain rfl : n = 1 := by omega
        obtain rfl : u = u' := by push_cast at k3; linarith
        have q1 : _ ≤ u := (rx (0, s) u X h0 h1 a b).2
        have q2 : u ≤ _ := (rx (2, s') u X' h0 h1 a' b').1
        exact fin1 rfl (hi 0 s u X h0 h1 a b d (le_antisymm q1 (by rw [ex]; exact q2)))
          (lo 2 s' u X' h0 h1 a' b' d' (le_antisymm (by rw [← ex]; exact q1) q2))
      · change u' = 2 - u + 2 * n at k3
        have h2 : n < 1 := cast (by push_cast; linarith)
        have h3 : -2 < n := cast (by push_cast; linarith)
        obtain rfl | rfl : n = 0 ∨ n = -1 := by omega
        · push_cast at k3
          obtain rfl : u = 1 := by linarith
          obtain rfl : u' = 1 := by linarith
          exact line rfl (ex.trans (s1 _ _)) ⟨rfl, .inr (.inl ⟨rfl, .inr ⟨rfl, rfl⟩⟩)⟩
        · push_cast at k3
          exact absurd (.inl ⟨rfl, by linarith⟩) d'
      · change 2 - u' = 2 - u + 2 * n at k3
        have h2 : n < 1 := cast (by push_cast; linarith)
        have h3 : -1 < n := cast (by push_cast; linarith)
        obtain rfl : n = 0 := by omega
        obtain rfl : u = u' := by push_cast at k3; linarith
        exact line rfl ex ⟨rfl, .inl rfl⟩
      · change 2 + u' = 2 - u + 2 * n at k3
        have h2 : n < 2 := cast (by push_cast; linarith)
        have h3 : -1 < n := cast (by push_cast; linarith)
        obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
        · push_cast at k3
          obtain rfl : u = 0 := by linarith
          obtain rfl : u' = 0 := by linarith
          exact line rfl (ex.trans (s0 _ _).symm) ⟨rfl, .inr (.inr ⟨rfl, .inl ⟨rfl, rfl⟩⟩)⟩
        · push_cast at k3
          exact absurd (.inr ⟨rfl, by linarith⟩) d'
      · change u' = 2 + u + 2 * n at k3
        have h2 : n < 0 := cast (by push_cast; linarith)
        have h3 : -2 < n := cast (by push_cast; linarith)
        obtain rfl : n = -1 := by omega
        obtain rfl : u = u' := by push_cast at k3; linarith
        have q1 : _ ≤ u := (rx (0, s') u X' h0 h1 a' b').2
        have q2 : u ≤ _ := (rx (2, s) u X h0 h1 a b).1
        exact fin1 rfl (lo 2 s u X h0 h1 a b d (le_antisymm (by rw [ex]; exact q1) q2))
          (hi 0 s' u X' h0 h1 a' b' d' (le_antisymm q1 (by rw [← ex]; exact q2)))
      · change 2 - u' = 2 + u + 2 * n at k3
        have h2 : n < 1 := cast (by push_cast; linarith)
        have h3 : -2 < n := cast (by push_cast; linarith)
        obtain rfl | rfl : n = 0 ∨ n = -1 := by omega
        · push_cast at k3
          obtain rfl : u = 0 := by linarith
          obtain rfl : u' = 0 := by linarith
          exact line rfl (ex.trans (s0 _ _)) ⟨rfl, .inr (.inr ⟨rfl, .inr ⟨rfl, rfl⟩⟩)⟩
        · push_cast at k3
          exact absurd (.inr ⟨rfl, by linarith⟩) d
      · change 2 + u' = 2 + u + 2 * n at k3
        have h2 : n < 1 := cast (by push_cast; linarith)
        have h3 : -1 < n := cast (by push_cast; linarith)
        obtain rfl : n = 0 := by omega
        obtain rfl : u = u' := by push_cast at k3; linarith
        exact line rfl ex ⟨rfl, .inl rfl⟩
    · dsimp only at k1 k2
      have hm : m = 0 ∨ m = 1 := by
        have h2 : m < 2 := cast (by push_cast; linarith)
        have h3 : -1 < m := cast (by push_cast; linarith)
        omega
      have ex : stripX (j, s) u X = m ∧ stripX (j', s') u' X' = m := by
        rcases hm with rfl | rfl <;> push_cast at k1 ⊢ <;> constructor <;> linarith
      obtain ⟨ex, ex'⟩ := ex
      rw [ex, ex'] at k2
      obtain ⟨N, hN⟩ : ∃ N : ℤ, stripC j' u' + stripC j u = 2 * N := ⟨2 * m + n, by push_cast; linarith⟩
      -- The curves `u = 0` and `u = 1` have only corners here.
      have ui : ∀ {j s u X}, stripX (j, s) u X = m → ¬(stripE (j, s) u X).IsCorner → u ≠ 0 ∧ u ≠ 1 := by
        intro j s u X h1 h2
        constructor <;> rintro rfl <;> rcases three j with rfl | rfl | rfl
        · exact h2 (cor _ _ _ m 0 h1 (by push_cast; rfl))
        · exact h2 (cor _ _ _ m 2 h1 (by change (2 : ℝ) - 0 = _; norm_num))
        · exact h2 (cor _ _ _ m 2 h1 (by change (2 : ℝ) + 0 = _; norm_num))
        · exact h2 (cor _ _ _ m 1 h1 (by push_cast; rfl))
        · exact h2 (cor _ _ _ m 1 h1 (by change (2 : ℝ) - 1 = _; norm_num))
        · exact h2 (cor _ _ _ m 3 h1 (by change (2 : ℝ) + 1 = _; norm_num))
      obtain ⟨u0, u1⟩ := ui ex nc
      obtain ⟨u0', u1'⟩ := ui ex' nc'
      have p0 := lt_of_le_of_ne h0 u0.symm
      have p1 := lt_of_le_of_ne h1 u1
      have p0' := lt_of_le_of_ne h0' u0'.symm
      have p1' := lt_of_le_of_ne h1' u1'
      -- An integral place is an end.
      have e1 : ∀ {j s u X}, 0 < u → u < 1 → 0 ≤ X → X ≤ 1 → ¬stripDead (j, true) u →
          stripX (j, s) u X = m → X = 1 := by
        intro j s u X p0 p1 a b d ex
        obtain ⟨q1, q2⟩ := rx (j, s) u X p0.le p1.le a b
        rw [ex] at q1 q2
        rcases hm with rfl | rfl <;> push_cast at ex q1 q2 <;> rcases three j with rfl | rfl | rfl
        · exact lo _ _ u X p0.le p1.le a b d ex
        · exact lo _ _ u X p0.le p1.le a b d ex
        · exact absurd q1 (not_le.2 p0)
        · exact absurd q2 (not_le.2 p1)
        · exact hi _ _ u X p0.le p1.le a b d ex
        · exact hi _ _ u X p0.le p1.le a b d ex
      refine fin1 ?_ (e1 p0 p1 a b d ex) (e1 p0' p1' a' b' d' ex')
      have key : ∀ {p q : ℤ}, (2 * p : ℝ) < stripC j' u' + stripC j u → stripC j' u' + stripC j u < 2 * q →
          p < N ∧ N < q := fun h h' => ⟨cast (by linarith), cast (by linarith)⟩
      rcases three j with rfl | rfl | rfl <;> rcases three j' with rfl | rfl | rfl
      · have := key (p := 0) (q := 1) (by change _ < u' + u; push_cast; linarith)
            (by change u' + u < _; push_cast; linarith)
        omega
      · have := key (p := 0) (q := 2) (by change _ < 2 - u' + u; push_cast; linarith)
          (by change 2 - u' + u < _; push_cast; linarith)
        obtain rfl : N = 1 := by omega
        change 2 - u' + u = _ at hN; push_cast at hN; linarith
      · have := key (p := 1) (q := 2) (by change _ < 2 + u' + u; push_cast; linarith)
          (by change 2 + u' + u < _; push_cast; linarith)
        omega
      · have := key (p := 0) (q := 2) (by change _ < u' + (2 - u); push_cast; linarith)
          (by change u' + (2 - u) < _; push_cast; linarith)
        obtain rfl : N = 1 := by omega
        change u' + (2 - u) = _ at hN; push_cast at hN; linarith
      · have := key (p := 1) (q := 2) (by change _ < 2 - u' + (2 - u); push_cast; linarith)
          (by change 2 - u' + (2 - u) < _; push_cast; linarith)
        omega
      · have := key (p := 1) (q := 3) (by change _ < 2 + u' + (2 - u); push_cast; linarith)
          (by change 2 + u' + (2 - u) < _; push_cast; linarith)
        obtain rfl : N = 2 := by omega
        change 2 + u' + (2 - u) = _ at hN; push_cast at hN; linarith
      · have := key (p := 1) (q := 2) (by change _ < u' + (2 + u); push_cast; linarith)
          (by change u' + (2 + u) < _; push_cast; linarith)
        omega
      · have := key (p := 1) (q := 3) (by change _ < 2 - u' + (2 + u); push_cast; linarith)
          (by change 2 - u' + (2 + u) < _; push_cast; linarith)
        obtain rfl : N = 2 := by omega
        change 2 - u' + (2 + u) = _ at hN; push_cast at hN; linarith
      · have := key (p := 2) (q := 3) (by change _ < 2 + u' + (2 + u); push_cast; linarith)
          (by change 2 + u' + (2 + u) < _; push_cast; linarith)
        omega
  have corner : ∀ (i : Fin 3 × Bool) u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 →
      ((stripE i u X).IsCorner ↔ stripDead i u ∨ ((u = 0 ∨ u = 1) ∧ X = 1)) := by
    intro i u X h0 h1 a b
    constructor
    · intro hc
      by_cases d : stripDead i u
      · exact .inl d
      right
      obtain ⟨m, n, e⟩ := Pillowcase.isCorner_mk.1 hc
      have k1 : stripX i u X = m := congrArg Prod.fst e
      have k2 : stripC i.1 u - 2 * stripX i u X = n := congrArg Prod.snd e
      obtain ⟨r0, r1⟩ := r01 i u X h0 h1 a b
      have hm : m = 0 ∨ m = 1 := by
        have h2 : m < 2 := Int.cast_lt.1 (show (m : ℝ) < (2 : ℤ) by push_cast; linarith)
        have h3 : -1 < m := Int.cast_lt.1 (show ((-1 : ℤ) : ℝ) < m by push_cast; linarith)
        omega
      have int : ∀ k : ℤ, u = k → u = 0 ∨ u = 1 := fun k hk => by
        have h2 : k < 2 := Int.cast_lt.1 (show (k : ℝ) < (2 : ℤ) by push_cast; linarith)
        have h3 : -1 < k := Int.cast_lt.1 (show ((-1 : ℤ) : ℝ) < k by push_cast; linarith)
        obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
        · left; rw [hk]; push_cast; rfl
        · right; rw [hk]; push_cast; rfl
      obtain ⟨j, s⟩ := i
      have hu : u = 0 ∨ u = 1 := by
        rw [k1] at k2
        rcases three j with rfl | rfl | rfl
        · change u - 2 * m = n at k2
          exact int (n + 2 * m) (by push_cast; linarith)
        · change 2 - u - 2 * m = n at k2
          exact int (2 - n - 2 * m) (by push_cast; linarith)
        · change 2 + u - 2 * m = n at k2
          exact int (n + 2 * m - 2) (by push_cast; linarith)
      refine ⟨hu, ?_⟩
      obtain ⟨q1, q2⟩ := rx (j, s) u X h0 h1 a b
      rw [k1] at q1 q2
      rcases hm with rfl | rfl <;> push_cast at k1 q1 q2 <;> rcases three j with rfl | rfl | rfl
      · exact lo _ _ u X h0 h1 a b d k1
      · exact lo _ _ u X h0 h1 a b d k1
      · exact lo _ _ u X h0 h1 a b d (k1.trans (le_antisymm h0 q1))
      · exact hi _ _ u X h0 h1 a b d (k1.trans (le_antisymm q2 h1))
      · exact hi _ _ u X h0 h1 a b d k1
      · exact hi _ _ u X h0 h1 a b d k1
    · rintro (d | ⟨hu, rfl⟩)
      · exact dc _ _ _ h0 h1 a b d
      · obtain ⟨k, hk⟩ : ∃ k : ℤ, u = k := hu.elim (fun h => ⟨0, by rw [h]; push_cast; rfl⟩)
          fun h => ⟨1, by rw [h]; push_cast; rfl⟩
        have hC : ∃ n : ℤ, stripC i.1 u = n := by
          rcases three i.1 with h | h | h <;> rw [h]
          · exact ⟨k, hk⟩
          · exact ⟨2 - k, by change 2 - u = _; rw [hk]; push_cast; rfl⟩
          · exact ⟨2 + k, by change 2 + u = _; rw [hk]; push_cast; rfl⟩
        obtain ⟨n, hn⟩ := hC
        have hX : ∃ m : ℤ, stripX i u 1 = m := by
          obtain ⟨j, s⟩ := i
          cases s
          · rw [xf j u h0 h1]
            rcases three j with rfl | rfl | rfl
            · exact ⟨0, by push_cast; rfl⟩
            · exact ⟨0, by push_cast; rfl⟩
            · exact ⟨k, hk⟩
          · rw [xt j u]
            rcases three j with rfl | rfl | rfl
            · exact ⟨k, hk⟩
            · exact ⟨1, by push_cast; rfl⟩
            · exact ⟨1, by push_cast; rfl⟩
        obtain ⟨m, hm⟩ := hX
        exact cor _ _ _ m n hm hn
  have zero : ∀ (i : Fin 3 × Bool) u, 0 ≤ u → u ≤ 1 → stripE i u 0 = stripE (i.1, !i.2) u 0 := by
    intro i u h0 h1
    unfold stripE
    rw [x0 i.1 i.2 u h0 h1, x0 i.1 (!i.2) u h0 h1]
  have cC : ∀ j, Continuous (stripC j) := fun j => by
    rcases three j with rfl | rfl | rfl
    · exact continuous_id
    · exact continuous_const.sub continuous_id
    · exact continuous_const.add continuous_id
  have cX : ∀ i, Continuous fun p : ℝ × ℝ => stripX i p.1 p.2 := by
    rintro ⟨j, s⟩
    have ce : Continuous fun p : ℝ × ℝ => (![-p.1, -p.1, p.1] j : ℝ) := by
      rcases three j with rfl | rfl | rfl
      · exact continuous_fst.neg
      · exact continuous_fst.neg
      · exact continuous_fst
    have c1 : Continuous fun p : ℝ × ℝ => stripC j p.1 := (cC j).comp continuous_fst
    have cW : Continuous fun p : ℝ × ℝ => stripW j p.1 p.2 :=
      ((continuous_const.sub continuous_snd).mul (c1.div_const 3)).add (continuous_snd.mul ce)
    cases s
    · have cm := cW.max (continuous_const (y := (0 : ℝ)))
      exact ((((continuous_const.sub (((c1.sub (continuous_const.mul cm)).sub continuous_const).abs)).add
        (continuous_const.mul cm)).add (cW.min continuous_const)).div_const 6)
    · exact (c1.sub cW).div_const 2
  refine ⟨⟨fun i => by simp only [Bool.not_not], ?_, zero, corner, ?_, ?_, ?_⟩, ?_, ?_⟩
  · -- Every point is on a strip.
    intro z
    obtain ⟨⟨x, y⟩, rfl⟩ := Quot.exists_rep z
    -- A number in `[-1, 1]` up to an even integer.
    have red : ∀ t : ℝ, ∃ m : ℤ, -1 ≤ t + 2 * m ∧ t + 2 * m ≤ 1 := fun t => by
      refine ⟨-⌊(t + 1) / 2⌋, ?_⟩
      have h1 := Int.floor_le ((t + 1) / 2)
      have h2 := Int.lt_floor_add_one ((t + 1) / 2)
      push_cast
      constructor <;> linarith
    -- The point on a strip with a given place.
    have on : ∀ j u x, 0 ≤ u → u ≤ 1 → ![0, 0, u] j ≤ x → x ≤ ![u, 1, 1] j →
        ∃ i X, 0 ≤ X ∧ X ≤ 1 ∧ stripE i u X = Pillowcase.mk (x, stripC j u - 2 * x) := by
      intro j u x h0 h1 hx hx'
      have cs : ∀ s, Continuous fun X => stripX (j, s) u X := fun s =>
        (cX (j, s)).comp (continuous_const.prodMk continuous_id)
      rcases le_total x (stripC j u / 3) with h | h
      · obtain ⟨X, ⟨a, b⟩, e⟩ := intermediate_value_Icc' (zero_le_one (α := ℝ)) (cs false).continuousOn
          (show x ∈ Icc (stripX (j, false) u 1) (stripX (j, false) u 0) by
            rw [xf j u h0 h1, x0 j _ u h0 h1]; exact ⟨hx, h⟩)
        exact ⟨(j, false), X, a, b, by unfold stripE; dsimp only at e ⊢; rw [e]⟩
      · obtain ⟨X, ⟨a, b⟩, e⟩ := intermediate_value_Icc (zero_le_one (α := ℝ)) (cs true).continuousOn
          (show x ∈ Icc (stripX (j, true) u 0) (stripX (j, true) u 1) by
            rw [xt j u, x0 j _ u h0 h1]; exact ⟨h, hx'⟩)
        exact ⟨(j, true), X, a, b, by unfold stripE; dsimp only at e ⊢; rw [e]⟩
    -- First with `2 x + y` in `[0, 1]`.
    have pos : ∀ x u : ℝ, 0 ≤ u → u ≤ 1 → ∃ i u' X, 0 ≤ u' ∧ u' ≤ 1 ∧ 0 ≤ X ∧ X ≤ 1 ∧
        stripE i u' X = Pillowcase.mk (x, u - 2 * x) := by
      intro x u h0 h1
      obtain ⟨m, m1, m2⟩ := red x
      have mv : ∀ (j : Fin 3) (x' : ℝ), PillowRel (x', stripC j u - 2 * x') (x, u - 2 * x) →
          ![0, 0, u] j ≤ x' → x' ≤ ![u, 1, 1] j → ∃ i u' X, 0 ≤ u' ∧ u' ≤ 1 ∧ 0 ≤ X ∧ X ≤ 1 ∧
            stripE i u' X = Pillowcase.mk (x, u - 2 * x) := fun j x' h a b => by
        obtain ⟨i, X, a3, a4, e⟩ := on j u x' h0 h1 a b
        exact ⟨i, u, X, h0, h1, a3, a4, e.trans (Pillowcase.mk_eq_iff.2 h)⟩
      rcases le_total 0 (x + 2 * m) with h | h
      · rcases le_total (x + 2 * m) u with h' | h'
        · refine mv 0 (x + 2 * m) ⟨-m, 2 * m, .inl ⟨?_, ?_⟩⟩ h h'
          · push_cast; ring
          · change _ = u - 2 * (x + 2 * m) + _; push_cast; ring
        · refine mv 2 (x + 2 * m) ⟨-m, 2 * m - 1, .inl ⟨?_, ?_⟩⟩ h' m2
          · push_cast; ring
          · change _ = 2 + u - 2 * (x + 2 * m) + _; push_cast; ring
      · refine mv 1 (-(x + 2 * m)) ⟨-m, 2 * m + 1, .inr ⟨?_, ?_⟩⟩ (by change (0 : ℝ) ≤ _; linarith)
          (by change _ ≤ (1 : ℝ); linarith)
        · push_cast; ring
        · change _ = -(2 - u - 2 * -(x + 2 * m)) + _; push_cast; ring
    obtain ⟨k, k1, k2⟩ := red (2 * x + y)
    rcases le_total 0 (2 * x + y + 2 * k) with h | h
    · obtain ⟨i, u', X, a1, a2, a3, a4, e⟩ := pos x _ h k2
      refine ⟨i, u', X, a1, a2, a3, a4, e.trans (Pillowcase.mk_eq_iff.2 ⟨0, -k, .inl ⟨?_, ?_⟩⟩)⟩
      · push_cast; ring
      · push_cast; ring
    · obtain ⟨i, u', X, a1, a2, a3, a4, e⟩ := pos (-x) (-(2 * x + y + 2 * k)) (by linarith) (by linarith)
      refine ⟨i, u', X, a1, a2, a3, a4, e.trans (Pillowcase.mk_eq_iff.2 ⟨0, -k, .inr ⟨?_, ?_⟩⟩)⟩
      · push_cast; ring
      · push_cast; ring
  · rintro i u (⟨-, h⟩ | ⟨-, h⟩)
    · exact .inl h
    · exact .inr h
  · intro i i' u h0 h1 h
    have half : (0 : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) ≤ 1 := by constructor <;> norm_num
    -- A strip that is one corner is constant.
    have const : ∀ (i : Fin 3 × Bool) X, stripDead i u → 0 ≤ X → X ≤ 1 → stripE i u X = stripE i u 0 := by
      intro i X d a b
      have : stripX i u X = stripX i u 0 := by
        obtain ⟨q1, q2⟩ := rx i u X h0 h1 a b
        obtain ⟨q3, q4⟩ := rx i u 0 h0 h1 le_rfl zero_le_one
        have : ![0, 0, u] i.1 = ![u, 1, 1] i.1 := by
          rcases d with ⟨hd, rfl⟩ | ⟨hd, rfl⟩ <;> rw [hd] <;> rfl
        rw [this] at q1 q3
        exact (le_antisymm q2 q1).trans (le_antisymm q3 q4)
      unfold stripE; rw [this]
    by_cases d : stripDead i u
    · have d' : stripDead i' u := by
        have := (corner i u 0 h0 h1 le_rfl zero_le_one).2 (.inl d)
        rw [h 0 le_rfl zero_le_one] at this
        exact ((corner i' u 0 h0 h1 le_rfl zero_le_one).1 this).resolve_right fun e => zero_ne_one e.2
      intro X a b
      rw [const (i.1, !i.2) X d a b, const (i'.1, !i'.2) X d' a b, ← zero i u h0 h1, ← zero i' u h0 h1]
      exact h 0 le_rfl zero_le_one
    · obtain ⟨-, -, p | p | ⟨p, -⟩⟩ := core h0 h1 half.1 half.2 h0 h1 half.1 half.2 (h _ half.1 half.2) fun hc =>
        ((corner i u _ h0 h1 half.1 half.2).1 hc).elim d fun e => absurd e.2 (by norm_num)
      · exact absurd p (by norm_num)
      · exact SS _ _ _ ⟨congrArg not p.1, p.2⟩
      · exact absurd p (by norm_num)
  · intro i u X i' u' X' h0 h1 a b h0' h1' a' b' e nc
    obtain ⟨h2, h3, h4⟩ := core h0 h1 a b h0' h1' a' b' e nc
    exact ⟨h2, h3, h4.imp id (Or.imp (SS _ _ _) (And.imp id (SS _ _ _)))⟩
  · intro i
    exact pillow_topology.1.comp ((cX i).prodMk (((cC i.1).comp continuous_fst).sub (continuous_const.mul (cX i))))
  · intro u h0 h1
    unfold stripE
    rw [xf 0 u h0 h1, xf 1 u h0 h1, xf 2 u h0 h1, xt 0 u, xt 1 u, xt 2 u]
    refine ⟨Pillowcase.mk_eq_iff.2 ⟨0, 1, .inr ⟨?_, ?_⟩⟩, Pillowcase.mk_eq_iff.2 ⟨1, 0, .inr ⟨?_, ?_⟩⟩,
      Pillowcase.mk_eq_iff.2 ⟨0, -1, .inl ⟨?_, ?_⟩⟩⟩
    · change (0 : ℝ) = -0 + 2 * ((0 : ℤ) : ℝ); push_cast; ring
    · change 2 - u - 2 * 0 = -(u - 2 * 0) + 2 * ((1 : ℤ) : ℝ); push_cast; ring
    · change (1 : ℝ) = -1 + 2 * ((1 : ℤ) : ℝ); push_cast; ring
    · change 2 + u - 2 * 1 = -(2 - u - 2 * 1) + 2 * ((0 : ℤ) : ℝ); push_cast; ring
    · change u = u + 2 * ((0 : ℤ) : ℝ); push_cast; ring
    · change u - 2 * u = 2 + u - 2 * u + 2 * ((-1 : ℤ) : ℝ); push_cast; ring

end QOU.Core.SimplexGluing

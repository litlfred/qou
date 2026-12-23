import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# SimplexGluing: a chart of the plane with two prescribed sectors

* `exists_cone_chart`: a piecewise linear homeomorphism of the plane that takes the sector `|u| ≤ |v| / 2`, `v ≤ 0`, to
  `(u / 8, - v / 2)`, and the sector `|u| ≤ |v| / 2`, `v ≥ 0`, to `(v / 2, u / 8)`. The line `v = 0`
  goes to the diagonal. The square `|u|, |v| ≤ 1` goes into
  the square `[-1/8, 25/32]²`, so it is also a chart of a circle of length 1 times a line.

Archimedean step: T3 `exists_cone_chart`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- **A chart of the plane with two prescribed sectors.** -/
theorem exists_cone_chart : ∃ e : ℝ × ℝ ≃ ℝ × ℝ, Continuous e ∧ Continuous e.symm ∧
    (∀ u v, |u| ≤ -v / 2 → e (u, v) = (u / 8, -v / 2)) ∧ (∀ u v, |u| ≤ v / 2 → e (u, v) = (v / 2, u / 8)) ∧
    (∀ u, 0 ≤ u → e (u, 0) = (9 * u / 16, 9 * u / 16) ∧ e (-u, 0) = (-(u / 8), -(u / 8))) ∧
    ∀ u v, |u| ≤ 1 → |v| ≤ 1 → (-1 / 8 ≤ (e (u, v)).1 ∧ (e (u, v)).1 ≤ 25 / 32) ∧
      (-1 / 8 ≤ (e (u, v)).2 ∧ (e (u, v)).2 ≤ 25 / 32) := by
  let g : ℝ → ℝ → ℝ := fun u v => if 0 ≤ v then max (9 * u / 16 + 7 * v / 32) (min (v / 2) (u / 8 + 9 * v / 16))
    else max (9 * u / 16 + 7 * v / 32) (u / 8)
  let w : ℝ → ℝ → ℝ := fun t y => min (16 * (t - y) / 7) (max (2 * t) (16 * (t - y) / 9))
  let U : ℝ → ℝ → ℝ := fun t y => 8 * min (min t y) ((t + y) / 9)
  let V : ℝ → ℝ → ℝ := fun t y => if y ≤ t then w t y else -w y t
  -- The three sectors for `v ≥ 0`, with the two coordinates.
  have g₁ : ∀ {u v : ℝ}, 0 ≤ v → |u| ≤ v / 2 → g u v = v / 2 ∧ g u (-v) = u / 8 := by
    intro u v h h'
    obtain ⟨h1, h2⟩ := abs_le.1 h'
    constructor
    · dsimp only [g]
      rw [if_pos h, min_eq_left (by linarith), max_eq_right (by linarith)]
    · dsimp only [g]
      split_ifs with h3
      · obtain rfl : v = 0 := by linarith
        obtain rfl : u = 0 := by linarith
        norm_num
      · exact max_eq_right (by linarith)
  have g₂ : ∀ {u v : ℝ}, 0 ≤ v → v / 2 ≤ u → g u v = 9 * u / 16 + 7 * v / 32 ∧ g u (-v) = 9 * u / 16 - 7 * v / 32 := by
    intro u v h h'
    constructor
    · dsimp only [g]
      rw [if_pos h]; exact max_eq_left ((min_le_left _ _).trans (by linarith))
    · dsimp only [g]
      split_ifs with h3
      · rw [max_eq_left ((min_le_left _ _).trans (by linarith))]; ring
      · rw [max_eq_left (by linarith)]; ring
  have g₃ : ∀ {u v : ℝ}, 0 ≤ v → u ≤ -(v / 2) → g u v = u / 8 + 9 * v / 16 ∧ g u (-v) = u / 8 := by
    intro u v h h'
    constructor
    · dsimp only [g]
      rw [if_pos h, min_eq_right (by linarith), max_eq_right (by linarith)]
    · dsimp only [g]
      split_ifs with h3
      · obtain rfl : v = 0 := by linarith
        rw [min_eq_right (by linarith), max_eq_right (by linarith)]; ring
      · exact max_eq_right (by linarith)
  have sect : ∀ u v : ℝ, |u| ≤ v / 2 ∨ v / 2 ≤ u ∨ u ≤ -(v / 2) := fun u v => by
    rcases le_total (v / 2) u with h | h
    · exact .inr (.inl h)
    · rcases le_total u (-(v / 2)) with h' | h'
      · exact .inr (.inr h')
      · exact .inl (abs_le.2 ⟨h', h⟩)
  -- Back from `(t, y)`, `y ≤ t`.
  have back : ∀ {u v : ℝ}, 0 ≤ v → g u (-v) ≤ g u v ∧ U (g u v) (g u (-v)) = u ∧ w (g u v) (g u (-v)) = v := by
    intro u v h
    rcases sect u v with h' | h' | h'
    · obtain ⟨e1, e2⟩ := g₁ h h'
      obtain ⟨h1, h2⟩ := abs_le.1 h'
      rw [e1, e2]
      refine ⟨by linarith, ?_, ?_⟩
      · dsimp only [U]
        rw [min_eq_right (by linarith : u / 8 ≤ v / 2), min_eq_left (by linarith)]; ring
      · dsimp only [w]
        rw [max_eq_left (by linarith), min_eq_right (by linarith)]; ring
    · obtain ⟨e1, e2⟩ := g₂ h h'
      rw [e1, e2]
      refine ⟨by linarith, ?_, ?_⟩
      · dsimp only [U]
        rw [min_eq_right (le_min (by linarith) (by linarith))]; ring
      · dsimp only [w]
        rw [min_eq_left (le_max_of_le_left (by linarith))]; ring
    · obtain ⟨e1, e2⟩ := g₃ h h'
      rw [e1, e2]
      refine ⟨by linarith, ?_, ?_⟩
      · dsimp only [U]
        rw [min_eq_right (by linarith : u / 8 ≤ u / 8 + 9 * v / 16), min_eq_left (by linarith)]; ring
      · dsimp only [w]
        rw [max_eq_right (by linarith), min_eq_right (by linarith)]; ring
  have forth : ∀ {t y : ℝ}, y ≤ t → 0 ≤ w t y ∧ g (U t y) (w t y) = t ∧ g (U t y) (-w t y) = y := by
    intro t y h
    rcases le_total t (8 * y) with h' | h'
    · have e1 : U t y = 8 * ((t + y) / 9) := by
        dsimp only [U]; rw [min_eq_right (le_min (by linarith) (by linarith))]
      have e2 : w t y = 16 * (t - y) / 7 := min_eq_left (le_max_of_le_left (by linarith))
      rw [e1, e2]
      obtain ⟨e3, e4⟩ := g₂ (u := 8 * ((t + y) / 9)) (v := 16 * (t - y) / 7) (by linarith) (by linarith)
      exact ⟨by linarith, by rw [e3]; ring, by rw [e4]; ring⟩
    · have e1 : U t y = 8 * y := by
        dsimp only [U]; rw [min_eq_right h, min_eq_left (by linarith)]
      rcases le_total (-(8 * y)) t with h2 | h2
      · have e2 : w t y = 2 * t := by
          dsimp only [w]; rw [max_eq_left (by linarith), min_eq_right (by linarith)]
        rw [e1, e2]
        obtain ⟨e3, e4⟩ := g₁ (u := 8 * y) (v := 2 * t) (by linarith) (abs_le.2 ⟨by linarith, by linarith⟩)
        exact ⟨by linarith, by rw [e3]; ring, by rw [e4]; ring⟩
      · have e2 : w t y = 16 * (t - y) / 9 := by
          dsimp only [w]; rw [max_eq_right (by linarith), min_eq_right (by linarith)]
        rw [e1, e2]
        obtain ⟨e3, e4⟩ := g₃ (u := 8 * y) (v := 16 * (t - y) / 9) (by linarith) (by linarith)
        exact ⟨by linarith, by rw [e3]; ring, by rw [e4]; ring⟩
  have Us : ∀ t y, U t y = U y t := fun t y => by dsimp only [U]; rw [min_comm t y, add_comm t y]
  have w0 : ∀ t, w t t = 0 := fun t => by
    dsimp only [w]; rw [sub_self, mul_zero, zero_div, zero_div, min_eq_left (le_max_right _ _)]
  have cg : Continuous fun d : ℝ × ℝ => g d.1 d.2 := by
    refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_const continuous_snd fun d h => ?_
    rw [← h]
    rcases le_total 0 d.1 with h | h
    · rw [max_eq_left ((min_le_left _ _).trans (by linarith)), max_eq_left (by linarith)]
    · rw [min_eq_right (by linarith)]; congr 1; ring
  have cV : Continuous fun d : ℝ × ℝ => V d.1 d.2 := by
    refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_snd continuous_fst fun d h => ?_
    rw [h, w0, neg_zero]
  have cU : Continuous fun d : ℝ × ℝ => U d.1 d.2 := by fun_prop
  refine ⟨⟨fun d => (g d.1 d.2, g d.1 (-d.2)), fun d => (U d.1 d.2, V d.1 d.2), ?_, ?_⟩, ?_, cU.prodMk cV,
    ?_, ?_, ?_, ?_⟩
  · rintro ⟨u, v⟩
    refine Prod.ext ?_ ?_
    · change U (g u v) (g u (-v)) = u
      rcases le_total 0 v with h | h
      · exact (back h).2.1
      · have := (back (u := u) (neg_nonneg.2 h)).2.1
        rwa [neg_neg, Us] at this
    · change V (g u v) (g u (-v)) = v
      rcases le_total 0 v with h | h
      · exact (if_pos (back h).1).trans (back h).2.2
      · obtain ⟨h1, -, h2⟩ := back (u := u) (neg_nonneg.2 h)
        rw [neg_neg] at h1 h2
        dsimp only [V]
        split_ifs with h3
        · have e := le_antisymm h1 h3
          rw [e, w0] at h2 ⊢
          linarith
        · rw [h2, neg_neg]
  · rintro ⟨t, y⟩
    change (g (U t y) (V t y), g (U t y) (-V t y)) = (t, y)
    dsimp only [V]
    split_ifs with h
    · rw [(forth h).2.1, (forth h).2.2]
    · obtain ⟨-, h1, h2⟩ := forth (not_le.1 h).le
      rw [neg_neg, Us, h1, h2]
  · exact cg.prodMk (cg.comp (continuous_fst.prodMk continuous_snd.neg))
  · intro u v h
    obtain ⟨h1, h2⟩ := g₁ (u := u) (v := -v) (by linarith [abs_nonneg u]) h
    rw [neg_neg] at h2
    exact Prod.ext h2 h1
  · intro u v h
    obtain ⟨h1, h2⟩ := g₁ (u := u) (v := v) (by linarith [abs_nonneg u]) h
    exact Prod.ext h1 h2
  · intro u h
    obtain ⟨h1, h2⟩ := g₂ (u := u) le_rfl (by linarith)
    obtain ⟨h3, h4⟩ := g₃ (u := -u) le_rfl (by linarith)
    exact ⟨Prod.ext (h1.trans (by ring)) (h2.trans (by ring)), Prod.ext (h3.trans (by ring)) (h4.trans (by ring))⟩
  · intro u v hu hv
    obtain ⟨u1, u2⟩ := abs_le.1 hu
    obtain ⟨v1, v2⟩ := abs_le.1 hv
    have key : ∀ {v : ℝ}, 0 ≤ v → v ≤ 1 → (-1 / 8 ≤ g u v ∧ g u v ≤ 25 / 32) ∧
        (-1 / 8 ≤ g u (-v) ∧ g u (-v) ≤ 25 / 32) := by
      intro v h h1
      rcases sect u v with h' | h' | h'
      · obtain ⟨e1, e2⟩ := g₁ h h'
        rw [e1, e2]; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
      · obtain ⟨e1, e2⟩ := g₂ h h'
        rw [e1, e2]; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
      · obtain ⟨e1, e2⟩ := g₃ h h'
        rw [e1, e2]; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
    rcases le_total 0 v with h | h
    · exact key h v2
    · have := key (neg_nonneg.2 h) (by linarith)
      rw [neg_neg] at this
      exact this.symm

end QOU.Core.SimplexGluing

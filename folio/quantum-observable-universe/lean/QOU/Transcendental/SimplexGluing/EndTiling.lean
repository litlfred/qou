import QOU.Core.EndTiles
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# SimplexGluing: the four triangles at a folded end tile a cylinder

* `exists_end_tiling`: maps `T s` of the four rectangles of `EndTile` to the plane; the first coordinate `t` is
  taken modulo 1. The lines `m = 1` of the triangles 0 and 2 go to the point `P = (0, 0)`. Without them the four
  rectangles cover the cylinder `-1 < u < 1` without the point `P`, and two points have the same image exactly when
  they are glued.

The triangles 1 and 3 fill most of the halves `u > 0` and `u < 0`. The triangles 0 and 2 are narrow bands on the
two sides of the lines `t = 0`, `u > 0` and `u = 0`.

Archimedean step: T3 `exists_end_tiling`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

set_option maxHeartbeats 1600000 in
/-- **The four triangles at a folded end tile a cylinder.** -/
theorem exists_end_tiling : ∃ T : Fin 4 → ℝ × ℝ → ℝ × ℝ, (∀ s, Continuous (T s)) ∧
    (∀ d, T 0 d = (max (d.1 - 1) 0 + d.2 * max (1 - d.1) 0 / 8,
      max (1 - d.1) 0 + d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8)) ∧
    (∀ d, T 2 d = (max (d.1 - 1) 0 - d.2 * max (1 - d.1) 0 / 8,
      max (1 - d.1) 0 - d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8)) ∧
    (∀ d, T 1 d = (d.1 + max (d.2 / 4 - d.1) 0 / 2 - max (d.2 / 4 - (1 - d.1)) 0 / 2,
      d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2)) ∧
    (∀ d, T 3 d = (d.1, -(d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2))) ∧
    (∀ s d, EndTile s d → (-1 / 8 ≤ (T s d).1 ∧ (T s d).1 ≤ 1) ∧ (-1 < (T s d).2 ∧ (T s d).2 < 1) ∧
      ((T s d).2 = 0 → (∃ n : ℤ, (T s d).1 = n) → (s = 0 ∨ s = 2) ∧ d.1 = 1)) ∧
    (∀ t u, 0 ≤ t → t < 1 → -1 < u → u < 1 → (u = 0 → t ≠ 0) →
      ∃ s d, EndTile s d ∧ ((s = 0 ∨ s = 2) → d.1 ≠ 1) ∧ (T s d).2 = u ∧ ∃ n : ℤ, (T s d).1 = t + n) ∧
    (∀ s d s' d', EndTile s d → EndTile s' d' → ((s = 0 ∨ s = 2) → d.1 ≠ 1) → ((s' = 0 ∨ s' = 2) → d'.1 ≠ 1) →
      (T s d).2 = (T s' d').2 → (∃ n : ℤ, (T s d).1 = (T s' d').1 + n) →
      (s, d) = (s', d') ∨ EndGlue (s, d) (s', d') ∨ EndGlue (s', d') (s, d)) ∧
    ∀ s d s' d', EndTile s d → EndTile s' d' → EndGlue (s, d) (s', d') →
      (T s d).2 = (T s' d').2 ∧ ∃ n : ℤ, (T s d).1 = (T s' d').1 + n := by
  let T₀ : ℝ × ℝ → ℝ × ℝ := fun d => (max (d.1 - 1) 0 + d.2 * max (1 - d.1) 0 / 8,
    max (1 - d.1) 0 + d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8)
  let T₂ : ℝ × ℝ → ℝ × ℝ := fun d => (max (d.1 - 1) 0 - d.2 * max (1 - d.1) 0 / 8,
    max (1 - d.1) 0 - d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8)
  let T₁ : ℝ × ℝ → ℝ × ℝ := fun d => (d.1 + max (d.2 / 4 - d.1) 0 / 2 - max (d.2 / 4 - (1 - d.1)) 0 / 2,
    d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2)
  let T₃ : ℝ × ℝ → ℝ × ℝ := fun d => (d.1, -(d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2))
  -- The triangles 0 and 2 on the two sides of `m = 1`.
  have a₀ : ∀ {m x : ℝ}, m ≤ 1 → T₀ (m, x) = (x * (1 - m) / 8, 1 - m) ∧ T₂ (m, x) = (-(x * (1 - m) / 8), 1 - m) := by
    intro m x h
    have h1 : max (m - 1) 0 = 0 := max_eq_right (by linarith)
    have h2 : max (1 - m) 0 = 1 - m := max_eq_left (by linarith)
    have h3 : max (min (m - 1) (2 - m)) 0 = 0 := max_eq_right ((min_le_left _ _).trans (by linarith))
    simp only [T₀, T₂, h1, h2, h3]
    constructor <;> exact Prod.ext (by dsimp only; ring) (by dsimp only; ring)
  have b₀ : ∀ {m x : ℝ}, 1 ≤ m → m ≤ 2 → T₀ (m, x) = (m - 1, x * min (m - 1) (2 - m) / 8) ∧
      T₂ (m, x) = (m - 1, -(x * min (m - 1) (2 - m) / 8)) := by
    intro m x h h'
    have h1 : max (m - 1) 0 = m - 1 := max_eq_left (by linarith)
    have h2 : max (1 - m) 0 = 0 := max_eq_right (by linarith)
    have h3 : max (min (m - 1) (2 - m)) 0 = min (m - 1) (2 - m) := max_eq_left (le_min (by linarith) (by linarith))
    simp only [T₀, T₂, h1, h2, h3]
    constructor <;> exact Prod.ext (by dsimp only; ring) (by dsimp only; ring)
  have mpos : ∀ {t : ℝ}, 0 < t → t < 1 → 0 < min t (1 - t) := fun h h' => lt_min h (by linarith)
  -- The triangle 1: where it goes, and how the point is found from the image.
  have a₁ : ∀ {θ y t u : ℝ}, 0 ≤ θ → θ ≤ 1 → 0 ≤ y → y < 1 → (y = 0 → 0 < θ ∧ θ < 1) → T₁ (θ, y) = (t, u) →
      (0 < u ∧ u < 1) ∧ (u / 8 ≤ t ∧ t ≤ 1 - u / 8) ∧ min t (1 - t) / 8 ≤ u ∧ (0 < t ∧ t < 1) ∧
        θ = t - max (u / 4 - t) 0 + max (u / 4 - (1 - t)) 0 ∧ y = u - max (min t (1 - t) / 4 - u) 0 := by
    intro θ y t u h1 h2 h3 h4 h5 e
    have e1 : θ + max (y / 4 - θ) 0 / 2 - max (y / 4 - (1 - θ)) 0 / 2 = t := congrArg Prod.fst e
    have e2 : y + max (min θ (1 - θ) / 4 - y) 0 / 2 = u := congrArg Prod.snd e
    have ml := min_le_left θ (1 - θ)
    have mr := min_le_right θ (1 - θ)
    have tl := min_le_left t (1 - t)
    have tr := min_le_right t (1 - t)
    rcases le_total θ (y / 4) with c | c
    · have y0 : 0 < y := h3.lt_of_ne fun h => by have := (h5 h.symm).1; linarith
      rw [max_eq_left (by linarith), max_eq_right (by linarith)] at e1
      rw [max_eq_right (by linarith)] at e2
      obtain rfl : t = θ / 2 + y / 8 := by linarith
      obtain rfl : u = y := by linarith
      rw [max_eq_left (by linarith : (0 : ℝ) ≤ u / 4 - (θ / 2 + u / 8)), max_eq_right (by linarith),
        max_eq_right (by linarith)]
      exact ⟨⟨y0, h4⟩, ⟨by linarith, by linarith⟩, by linarith, ⟨by linarith, by linarith⟩, by ring, by ring⟩
    · rcases le_total (1 - θ) (y / 4) with c' | c'
      · have y0 : 0 < y := h3.lt_of_ne fun h => by have := (h5 h.symm).2; linarith
        rw [max_eq_right (by linarith), max_eq_left (by linarith)] at e1
        rw [max_eq_right (by linarith)] at e2
        obtain rfl : t = θ - (y / 4 - (1 - θ)) / 2 := by linarith
        obtain rfl : u = y := by linarith
        rw [max_eq_right (by linarith : u / 4 - (θ - (u / 4 - (1 - θ)) / 2) ≤ 0), max_eq_left (by linarith),
          max_eq_right (by linarith)]
        exact ⟨⟨y0, h4⟩, ⟨by linarith, by linarith⟩, by linarith, ⟨by linarith, by linarith⟩, by ring, by ring⟩
      · have t0 : 0 < θ ∧ θ < 1 := by
          rcases h3.eq_or_lt with h | h
          · exact h5 h.symm
          · exact ⟨by linarith, by linarith⟩
        have p := mpos t0.1 t0.2
        rw [max_eq_right (by linarith), max_eq_right (by linarith)] at e1
        obtain rfl : t = θ := by linarith
        rcases le_total (min t (1 - t) / 4) y with c'' | c''
        · rw [max_eq_right (by linarith)] at e2
          obtain rfl : u = y := by linarith
          rw [max_eq_right (by linarith), max_eq_right (by linarith), max_eq_right (by linarith)]
          exact ⟨⟨by linarith, h4⟩, ⟨by linarith, by linarith⟩, by linarith, t0, by ring, by ring⟩
        · rw [max_eq_left (by linarith)] at e2
          obtain rfl : u = y + (min t (1 - t) / 4 - y) / 2 := by linarith
          rw [max_eq_right (by linarith), max_eq_right (by linarith),
            max_eq_left (by linarith : (0 : ℝ) ≤ min t (1 - t) / 4 - (y + (min t (1 - t) / 4 - y) / 2))]
          exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, by linarith, t0, by ring, by ring⟩
  have a₃ : ∀ {θ y t u : ℝ}, 0 ≤ θ → θ ≤ 1 → 0 ≤ y → y < 1 → (y = 0 → 0 < θ ∧ θ < 1) → T₃ (θ, y) = (t, u) →
      (-1 < u ∧ u < 0) ∧ (0 ≤ t ∧ t ≤ 1) ∧ min t (1 - t) / 8 ≤ -u ∧
        θ = t ∧ y = -u - max (min t (1 - t) / 4 + u) 0 := by
    intro θ y t u h1 h2 h3 h4 h5 e
    obtain rfl : θ = t := congrArg Prod.fst e
    have e2 : -(y + max (min θ (1 - θ) / 4 - y) 0 / 2) = u := congrArg Prod.snd e
    have ml := min_le_left θ (1 - θ)
    have mr := min_le_right θ (1 - θ)
    have m0 : 0 ≤ min θ (1 - θ) := le_min h1 (by linarith)
    have pp : y = 0 → 0 < min θ (1 - θ) := fun h => mpos (h5 h).1 (h5 h).2
    rcases le_total (min θ (1 - θ) / 4) y with c | c
    · rw [max_eq_right (by linarith)] at e2
      obtain rfl : u = -y := by linarith
      have y0 : 0 < y := h3.lt_of_ne fun h => by have := pp h.symm; linarith
      rw [max_eq_right (by linarith)]
      exact ⟨⟨by linarith, by linarith⟩, ⟨h1, h2⟩, by linarith, rfl, by ring⟩
    · rw [max_eq_left (by linarith)] at e2
      obtain rfl : u = -(y + (min θ (1 - θ) / 4 - y) / 2) := by linarith
      have y0 : 0 < y + min θ (1 - θ) := by
        rcases h3.eq_or_lt with h | h
        · linarith [pp h.symm]
        · linarith
      rw [max_eq_left (by linarith)]
      exact ⟨⟨by linarith, by linarith⟩, ⟨h1, h2⟩, by linarith, rfl, by ring⟩
  -- The triangles 0 and 2.
  have c₀ : ∀ {m x t u : ℝ}, 0 < m → m < 2 → 0 ≤ x → x ≤ 1 → m ≠ 1 → T₀ (m, x) = (t, u) →
      ((0 < u ∧ u < 1) ∧ m = 1 - u ∧ t = x * u / 8 ∧ 0 ≤ t ∧ t ≤ u / 8) ∨
        ((0 < t ∧ t < 1) ∧ m = 1 + t ∧ u = x * min t (1 - t) / 8 ∧ 0 ≤ u ∧ u ≤ min t (1 - t) / 8) := by
    intro m x t u h1 h2 h3 h4 hm e
    rcases lt_or_gt_of_ne hm with h | h
    · rw [(a₀ h.le).1] at e
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      have p := mul_nonneg h3 (by linarith : 0 ≤ 1 - m)
      have q := mul_le_of_le_one_left (by linarith : 0 ≤ 1 - m) h4
      exact .inl ⟨⟨by linarith, by linarith⟩, by ring, rfl, by linarith, by linarith⟩
    · rw [(b₀ h.le h2.le).1] at e
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      have e' : 1 - (m - 1) = 2 - m := by ring
      have p := mpos (by linarith : 0 < m - 1) (by linarith : m - 1 < 1)
      rw [e'] at p ⊢
      have p' := mul_nonneg h3 p.le
      have q := mul_le_of_le_one_left p.le h4
      exact .inr ⟨⟨by linarith, by linarith⟩, by ring, rfl, by linarith, by linarith⟩
  have c₂ : ∀ {m x t u : ℝ}, 0 < m → m < 2 → 0 ≤ x → x ≤ 1 → m ≠ 1 → T₂ (m, x) = (t, u) →
      ((0 < u ∧ u < 1) ∧ m = 1 - u ∧ -t = x * u / 8 ∧ t ≤ 0 ∧ -t ≤ u / 8) ∨
        ((0 < t ∧ t < 1) ∧ m = 1 + t ∧ -u = x * min t (1 - t) / 8 ∧ u ≤ 0 ∧ -u ≤ min t (1 - t) / 8) := by
    intro m x t u h1 h2 h3 h4 hm e
    rcases lt_or_gt_of_ne hm with h | h
    · rw [(a₀ h.le).2] at e
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      have := c₀ h1 h2 h3 h4 hm (a₀ h.le).1
      rw [neg_neg]
      rcases this with ⟨k1, k2, k3, k4, k5⟩ | ⟨-, k2, -⟩
      · exact .inl ⟨k1, k2, k3, by linarith, k5⟩
      · have := mul_nonneg h3 (by linarith : 0 ≤ 1 - m); linarith
    · rw [(b₀ h.le h2.le).2] at e
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      have := c₀ h1 h2 h3 h4 hm (b₀ h.le h2.le).1
      rw [neg_neg]
      have p := mul_nonneg h3 (mpos (by linarith : 0 < m - 1) (by linarith : m - 1 < 1)).le
      rw [show 1 - (m - 1) = 2 - m by ring] at p
      rcases this with ⟨-, k2, -⟩ | ⟨k1, k2, k3, k4, k5⟩
      · linarith
      · exact .inr ⟨k1, k2, k3, by linarith, k5⟩
  have tile₁ : ∀ {θ y : ℝ}, (0 ≤ θ ∧ θ ≤ 1) ∧ (0 ≤ y ∧ y < 1) ∧ (y = 0 → 0 < θ ∧ θ < 1) →
      EndTile 1 (θ, y) ∧ EndTile 3 (θ, y) := fun h => ⟨(if_pos (.inl rfl)).mpr h, (if_pos (.inr rfl)).mpr h⟩
  have tile₁' : ∀ {s : Fin 4} {θ y : ℝ}, (s = 1 ∨ s = 3) → EndTile s (θ, y) →
      (0 ≤ θ ∧ θ ≤ 1) ∧ (0 ≤ y ∧ y < 1) ∧ (y = 0 → 0 < θ ∧ θ < 1) := fun hs h => (if_pos hs).mp h
  have tile₀' : ∀ {s : Fin 4} {m x : ℝ}, ¬(s = 1 ∨ s = 3) → EndTile s (m, x) →
      (0 < m ∧ m < 2) ∧ (0 ≤ x ∧ x ≤ 1) ∧ (m = 1 → x < 1) := fun hs h => (if_neg hs).mp h
  have tile₀ : ∀ {s : Fin 4} {m x : ℝ}, ¬(s = 1 ∨ s = 3) → (0 < m ∧ m < 2) → (0 ≤ x ∧ x ≤ 1) → m ≠ 1 →
      EndTile s (m, x) := fun hs h1 h2 h3 => (if_neg hs).mpr ⟨h1, h2, fun e => absurd e h3⟩
  have n0 : ¬((0 : Fin 4) = 1 ∨ (0 : Fin 4) = 3) := by decide
  have n2 : ¬((2 : Fin 4) = 1 ∨ (2 : Fin 4) = 3) := by decide
  -- Two numbers that differ by an integer less than 2.
  have int : ∀ {t t' : ℝ}, -1 / 8 ≤ t → t ≤ 1 → -1 / 8 ≤ t' → t' ≤ 1 → (∃ n : ℤ, t = t' + n) →
      t = t' ∨ t = t' + 1 ∨ t' = t + 1 := by
    rintro t t' h1 h2 h3 h4 ⟨n, e⟩
    have k1 : (n : ℝ) < 2 := by linarith
    have k2 : (-2 : ℝ) < n := by linarith
    have k1' : n < 2 := by exact_mod_cast k1
    have k2' : -2 < n := by exact_mod_cast k2
    obtain rfl | rfl | rfl : n = -1 ∨ n = 0 ∨ n = 1 := by omega
    · push_cast at e; exact .inr (.inr (by linarith))
    · push_cast at e; exact .inl (by linarith)
    · push_cast at e; exact .inr (.inl e)
  have cancel : ∀ {x x' u : ℝ}, 0 < u → x * u / 8 = x' * u / 8 → x = x' := fun hu h =>
    mul_right_cancel₀ hu.ne' (by linarith)
  let T : Fin 4 → ℝ × ℝ → ℝ × ℝ := ![T₀, T₁, T₂, T₃]
  have rng : ∀ s d, EndTile s d → (-1 / 8 ≤ (T s d).1 ∧ (T s d).1 ≤ 1) ∧ (-1 < (T s d).2 ∧ (T s d).2 < 1) ∧
      ((T s d).2 = 0 → (∃ n : ℤ, (T s d).1 = n) → (s = 0 ∨ s = 2) ∧ d.1 = 1) := by
    have noint : ∀ {t : ℝ}, 0 < t → t < 1 → ¬∃ n : ℤ, t = n := by
      rintro t h h' ⟨n, rfl⟩
      have h1 : 0 < n := by exact_mod_cast h
      have h2 : n < 1 := by exact_mod_cast h'
      omega
    rintro s ⟨a, b⟩ hd
    obtain ⟨t, u, hT⟩ : ∃ t u, T s (a, b) = (t, u) := ⟨_, _, rfl⟩
    rw [hT]
    dsimp only
    have tl := min_le_left t (1 - t)
    fin_cases s
    · obtain ⟨h1, h2, -⟩ := tile₀' n0 hd
      by_cases hm : a = 1
      · subst hm
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj ((a₀ le_rfl).1.symm.trans hT)
        rw [sub_self, mul_zero, zero_div]
        exact ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, fun _ _ => ⟨.inl rfl, rfl⟩⟩
      · rcases c₀ h1.1 h1.2 h2.1 h2.2 hm hT with ⟨k1, -, -, k4, k5⟩ | ⟨k1, -, -, k4, k5⟩
        · exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, k1.2⟩, fun h => absurd h k1.1.ne'⟩
        · exact ⟨⟨by linarith, k1.2.le⟩, ⟨by linarith, by linarith⟩, fun _ h => absurd h (noint k1.1 k1.2)⟩
    · obtain ⟨h1, h2, h3⟩ := tile₁' (.inl rfl) hd
      obtain ⟨k1, -, -, k4, -⟩ := a₁ h1.1 h1.2 h2.1 h2.2 h3 hT
      exact ⟨⟨by linarith, k4.2.le⟩, ⟨by linarith, k1.2⟩, fun h => absurd h k1.1.ne'⟩
    · obtain ⟨h1, h2, -⟩ := tile₀' n2 hd
      by_cases hm : a = 1
      · subst hm
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj ((a₀ le_rfl).2.symm.trans hT)
        rw [sub_self, mul_zero, zero_div, neg_zero]
        exact ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, fun _ _ => ⟨.inr rfl, rfl⟩⟩
      · rcases c₂ h1.1 h1.2 h2.1 h2.2 hm hT with ⟨k1, -, -, k4, k5⟩ | ⟨k1, -, -, k4, k5⟩
        · exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, k1.2⟩, fun h => absurd h k1.1.ne'⟩
        · exact ⟨⟨by linarith, k1.2.le⟩, ⟨by linarith, by linarith⟩, fun _ h => absurd h (noint k1.1 k1.2)⟩
    · obtain ⟨h1, h2, h3⟩ := tile₁' (.inr rfl) hd
      obtain ⟨k1, k2, -⟩ := a₃ h1.1 h1.2 h2.1 h2.2 h3 hT
      exact ⟨⟨by linarith, k2.2⟩, ⟨k1.1, by linarith⟩, fun h => absurd h k1.2.ne⟩
  -- The fibres.
  have fib : ∀ s d s' d', s ≤ s' → EndTile s d → EndTile s' d' → ((s = 0 ∨ s = 2) → d.1 ≠ 1) →
      ((s' = 0 ∨ s' = 2) → d'.1 ≠ 1) → (T s d).2 = (T s' d').2 → (∃ n : ℤ, (T s d).1 = (T s' d').1 + n) →
      (s, d) = (s', d') ∨ EndGlue (s, d) (s', d') ∨ EndGlue (s', d') (s, d) := by
    rintro s ⟨a, b⟩ s' ⟨a', b'⟩ hs hd hd' h1 h1' e2 e1
    have r := rng s _ hd
    have r' := rng s' _ hd'
    have e := int r.1.1 r.1.2 r'.1.1 r'.1.2 e1
    clear e1 r r'
    obtain ⟨t, u, hT⟩ : ∃ t u, T s (a, b) = (t, u) := ⟨_, _, rfl⟩
    obtain ⟨t', u', hT'⟩ : ∃ t u, T s' (a', b') = (t, u) := ⟨_, _, rfl⟩
    rw [hT, hT'] at e2 e
    dsimp only at e2 e
    subst e2
    have tl := min_le_left t (1 - t); have tr := min_le_right t (1 - t)
    have tl' := min_le_left t' (1 - t'); have tr' := min_le_right t' (1 - t')
    have same : ∀ {s : Fin 4} {x y x' y' : ℝ}, x = x' → y = y' → (s, x, y) = (s, x', y') := by
      rintro s x y x' y' rfl rfl; rfl
    fin_cases s <;> fin_cases s' <;> first | exact absurd hs (by decide) | skip
    -- 0 and 0
    · obtain ⟨p1, p2, -⟩ := tile₀' n0 hd
      obtain ⟨p1', p2', -⟩ := tile₀' n0 hd'
      refine .inl ?_
      rcases c₀ p1.1 p1.2 p2.1 p2.2 (h1 (.inl rfl)) hT with ⟨k1, k2, k3, k4, k5⟩ | ⟨k1, k2, k3, k4, k5⟩ <;>
        rcases c₀ p1'.1 p1'.2 p2'.1 p2'.2 (h1' (.inl rfl)) hT' with
          ⟨l1, l2, l3, l4, l5⟩ | ⟨l1, l2, l3, l4, l5⟩
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        exact same (by linarith) (cancel k1.1 (k3.symm.trans l3))
      · rcases e with e | e | e <;> linarith
      · rcases e with e | e | e <;> linarith
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        exact same (by linarith) (cancel (mpos k1.1 k1.2) (k3.symm.trans l3))
    -- 0 and 1
    · obtain ⟨p1, p2, -⟩ := tile₀' n0 hd
      obtain ⟨p1', p2', p3'⟩ := tile₁' (.inl rfl) hd'
      obtain ⟨l1, l2, l3, l4, l5, l6⟩ := a₁ p1'.1 p1'.2 p2'.1 p2'.2 p3' hT'
      refine .inr (.inr ?_)
      rcases c₀ p1.1 p1.2 p2.1 p2.2 (h1 (.inl rfl)) hT with ⟨k1, k2, k3, k4, k5⟩ | ⟨k1, k2, k3, k4, k5⟩
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        have ht : t = u / 8 := le_antisymm k5 l2.1
        obtain rfl : b = 1 := cancel k1.1 (by rw [← k3, ht, one_mul])
        rw [max_eq_left (by linarith), max_eq_right (by linarith)] at l5
        rw [max_eq_right (by linarith)] at l6
        obtain rfl : a' = 0 := by linarith
        obtain rfl : b' = u := by linarith
        rw [k2]; exact .left _
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        have p := mpos k1.1 k1.2
        have hu : u = min t (1 - t) / 8 := le_antisymm k5 l3
        obtain rfl : b = 1 := cancel p (by rw [← k3, hu, one_mul])
        rw [max_eq_right (by linarith), max_eq_right (by linarith)] at l5
        rw [max_eq_left (by linarith)] at l6
        obtain rfl : a' = t := by linarith
        obtain rfl : b' = 0 := by linarith
        rw [k2]; exact .low _
    -- 0 and 2
    · obtain ⟨p1, p2, -⟩ := tile₀' n0 hd
      obtain ⟨p1', p2', -⟩ := tile₀' n2 hd'
      refine .inr (.inl ?_)
      rcases c₀ p1.1 p1.2 p2.1 p2.2 (h1 (.inl rfl)) hT with ⟨k1, k2, k3, k4, k5⟩ | ⟨k1, k2, k3, k4, k5⟩ <;>
        rcases c₂ p1'.1 p1'.2 p2'.1 p2'.2 (h1' (.inr rfl)) hT' with
          ⟨l1, l2, l3, l4, l5⟩ | ⟨l1, l2, l3, l4, l5⟩
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        obtain rfl : t = 0 := le_antisymm l4 k4
        obtain rfl : b = 0 := cancel k1.1 (by rw [← k3]; ring)
        obtain rfl : b' = 0 := cancel k1.1 (by rw [← l3]; ring)
        obtain rfl : a = a' := by linarith
        exact .mid _
      · linarith
      · rcases e with e | e | e <;> linarith
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        obtain rfl : u = 0 := le_antisymm l4 k4
        have p := mpos k1.1 k1.2
        obtain rfl : b = 0 := cancel p (by rw [← k3]; ring)
        obtain rfl : b' = 0 := cancel p (by rw [← l3]; ring)
        obtain rfl : a = a' := by linarith
        exact .mid _
    -- 0 and 3
    · obtain ⟨p1, p2, -⟩ := tile₀' n0 hd
      obtain ⟨p1', p2', p3'⟩ := tile₁' (.inr rfl) hd'
      obtain ⟨l1, -⟩ := a₃ p1'.1 p1'.2 p2'.1 p2'.2 p3' hT'
      rcases c₀ p1.1 p1.2 p2.1 p2.2 (h1 (.inl rfl)) hT with ⟨k1, -⟩ | ⟨-, -, -, k4, -⟩ <;> linarith
    -- 1 and 1
    · obtain ⟨p1, p2, p3⟩ := tile₁' (.inl rfl) hd
      obtain ⟨p1', p2', p3'⟩ := tile₁' (.inl rfl) hd'
      obtain ⟨k1, k2, k3, k4, k5, k6⟩ := a₁ p1.1 p1.2 p2.1 p2.2 p3 hT
      obtain ⟨l1, l2, l3, l4, l5, l6⟩ := a₁ p1'.1 p1'.2 p2'.1 p2'.2 p3' hT'
      obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
      exact .inl (same (k5.trans l5.symm) (k6.trans l6.symm))
    -- 1 and 2
    · obtain ⟨p1, p2, p3⟩ := tile₁' (.inl rfl) hd
      obtain ⟨p1', p2', -⟩ := tile₀' n2 hd'
      obtain ⟨k1, k2, k3, k4, k5, k6⟩ := a₁ p1.1 p1.2 p2.1 p2.2 p3 hT
      refine .inr (.inl ?_)
      rcases c₂ p1'.1 p1'.2 p2'.1 p2'.2 (h1' (.inr rfl)) hT' with ⟨l1, l2, l3, l4, l5⟩ | ⟨l1, l2, l3, l4, l5⟩
      · have ht : t = t' + 1 := by rcases e with e | e | e <;> linarith
        have ht' : -t' = u / 8 := by linarith
        obtain rfl : b' = 1 := cancel l1.1 (by rw [← l3, ht', one_mul])
        rw [max_eq_right (by linarith), max_eq_left (by linarith)] at k5
        rw [max_eq_right (by linarith)] at k6
        obtain rfl : a = 1 := by linarith
        obtain rfl : b = u := by linarith
        rw [l2]; exact .right _
      · linarith
    -- 1 and 3
    · obtain ⟨p1, p2, p3⟩ := tile₁' (.inl rfl) hd
      obtain ⟨p1', p2', p3'⟩ := tile₁' (.inr rfl) hd'
      obtain ⟨k1, -⟩ := a₁ p1.1 p1.2 p2.1 p2.2 p3 hT
      obtain ⟨l1, -⟩ := a₃ p1'.1 p1'.2 p2'.1 p2'.2 p3' hT'
      linarith
    -- 2 and 2
    · obtain ⟨p1, p2, -⟩ := tile₀' n2 hd
      obtain ⟨p1', p2', -⟩ := tile₀' n2 hd'
      refine .inl ?_
      rcases c₂ p1.1 p1.2 p2.1 p2.2 (h1 (.inr rfl)) hT with ⟨k1, k2, k3, k4, k5⟩ | ⟨k1, k2, k3, k4, k5⟩ <;>
        rcases c₂ p1'.1 p1'.2 p2'.1 p2'.2 (h1' (.inr rfl)) hT' with
          ⟨l1, l2, l3, l4, l5⟩ | ⟨l1, l2, l3, l4, l5⟩
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        exact same (by linarith) (cancel k1.1 (k3.symm.trans l3))
      · linarith
      · linarith
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        exact same (by linarith) (cancel (mpos k1.1 k1.2) (k3.symm.trans l3))
    -- 2 and 3
    · obtain ⟨p1, p2, -⟩ := tile₀' n2 hd
      obtain ⟨p1', p2', p3'⟩ := tile₁' (.inr rfl) hd'
      obtain ⟨l1, l2, l3, l5, l6⟩ := a₃ p1'.1 p1'.2 p2'.1 p2'.2 p3' hT'
      refine .inr (.inr ?_)
      rcases c₂ p1.1 p1.2 p2.1 p2.2 (h1 (.inr rfl)) hT with ⟨k1, k2, k3, k4, k5⟩ | ⟨k1, k2, k3, k4, k5⟩
      · linarith
      · obtain rfl : t = t' := by rcases e with e | e | e <;> linarith
        have p := mpos k1.1 k1.2
        have hu : -u = min t (1 - t) / 8 := le_antisymm k5 l3
        obtain rfl : b = 1 := cancel p (by rw [← k3, hu, one_mul])
        rw [max_eq_left (by linarith)] at l6
        obtain rfl : b' = 0 := by linarith
        rw [k2, l5]; exact .loop _
    -- 3 and 3
    · obtain ⟨p1, p2, p3⟩ := tile₁' (.inr rfl) hd
      obtain ⟨p1', p2', p3'⟩ := tile₁' (.inr rfl) hd'
      obtain ⟨k1, k2, k3, k5, k6⟩ := a₃ p1.1 p1.2 p2.1 p2.2 p3 hT
      obtain ⟨l1, l2, l3, l5, l6⟩ := a₃ p1'.1 p1'.2 p2'.1 p2'.2 p3' hT'
      have sw : min (1 : ℝ) (1 - 1) = min 0 (1 - 0) := by norm_num
      rcases e with e | e | e
      · subst e; exact .inl (same (k5.trans l5.symm) (k6.trans l6.symm))
      · obtain rfl : t = 1 := by linarith
        obtain rfl : t' = 0 := by linarith
        obtain rfl : b = b' := by rw [k6, l6, sw]
        rw [k5, l5]; exact .inr (.inr (.ray _))
      · obtain rfl : t' = 1 := by linarith
        obtain rfl : t = 0 := by linarith
        obtain rfl : b = b' := by rw [k6, l6, sw]
        rw [k5, l5]; exact .inr (.inl (.ray _))
  refine ⟨T, ?_, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, rng, ?_, ?_, ?_⟩
  · intro s
    fin_cases s
    · change Continuous T₀; fun_prop
    · change Continuous T₁; fun_prop
    · change Continuous T₂; fun_prop
    · change Continuous T₃; fun_prop
  · intro t u h1 h2 h3 h4 h5
    have tl := min_le_left t (1 - t); have tr := min_le_right t (1 - t)
    have b8 : ∀ {x p : ℝ}, 0 < p → 0 ≤ x → x ≤ p / 8 → 0 ≤ 8 * x / p ∧ 8 * x / p ≤ 1 ∧ 8 * x / p * p / 8 = x := by
      intro x p hp hx hx'
      refine ⟨div_nonneg (by linarith) hp.le, (div_le_one hp).2 (by linarith), ?_⟩
      rw [div_mul_cancel₀ _ hp.ne']; ring
    have zero : ∀ {x : ℝ}, x = t → ∃ n : ℤ, x = t + n := fun h => ⟨0, by push_cast; linarith⟩
    -- Near the line `u = 0` and near the line `t = 0`, `u > 0`.
    have axis : 0 < t → -(min t (1 - t) / 8) ≤ u → u ≤ min t (1 - t) / 8 → ∃ s d, EndTile s d ∧
        ((s = 0 ∨ s = 2) → d.1 ≠ 1) ∧ (T s d).2 = u ∧ ∃ n : ℤ, (T s d).1 = t + n := by
      intro ht k1 k2
      have p := mpos ht h2
      have hm : (1 + t) ≠ 1 := by linarith
      have e : min (1 + t - 1) (2 - (1 + t)) = min t (1 - t) := by congr 1 <;> ring
      rcases le_total 0 u with hu | hu
      · obtain ⟨g1, g2, g3⟩ := b8 p hu k2
        have e' : T 0 (1 + t, 8 * u / min t (1 - t)) = (t, u) := by
          refine (b₀ (by linarith) (by linarith)).1.trans ?_
          rw [e, g3]; exact Prod.ext (by dsimp only; ring) rfl
        exact ⟨0, _, tile₀ n0 ⟨by linarith, by linarith⟩ ⟨g1, g2⟩ hm, fun _ => hm, congrArg Prod.snd e',
          zero (congrArg Prod.fst e')⟩
      · obtain ⟨g1, g2, g3⟩ := b8 p (by linarith : 0 ≤ -u) (by linarith)
        have e' : T 2 (1 + t, 8 * -u / min t (1 - t)) = (t, u) := by
          refine (b₀ (by linarith) (by linarith)).2.trans ?_
          rw [e, g3]; exact Prod.ext (by dsimp only; ring) (by dsimp only; ring)
        exact ⟨2, _, tile₀ n2 ⟨by linarith, by linarith⟩ ⟨g1, g2⟩ hm, fun _ => hm, congrArg Prod.snd e',
          zero (congrArg Prod.fst e')⟩
    rcases lt_trichotomy u 0 with hu | hu | hu
    · by_cases c : -(min t (1 - t) / 8) ≤ u ∧ 0 < t
      · exact axis c.2 c.1 (by linarith [mpos c.2 h2])
      · -- The triangle 3.
        have c' : u ≤ -(min t (1 - t) / 8) := by
          by_contra hc
          refine c ⟨by linarith, h1.lt_of_ne fun h => hc ?_⟩
          rw [← h, sub_zero, min_eq_left zero_le_one]; linarith
        have m0 : 0 ≤ min t (1 - t) := le_min h1 (by linarith)
        obtain ⟨y, y0, y1, y2, y3⟩ : ∃ y, 0 ≤ y ∧ y < 1 ∧ (y = 0 → min t (1 - t) / 8 = -u) ∧
            y + max (min t (1 - t) / 4 - y) 0 / 2 = -u := by
          rcases le_total (min t (1 - t) / 4) (-u) with q | q
          · exact ⟨-u, by linarith, by linarith, fun h => by linarith, by
              rw [max_eq_right (by linarith)]; ring⟩
          · exact ⟨-u - (min t (1 - t) / 4 + u), by linarith, by linarith, fun h => by linarith, by
              rw [max_eq_left (by linarith)]; ring⟩
        have e' : T 3 (t, y) = (t, u) := Prod.ext rfl (by
          change -(y + max (min t (1 - t) / 4 - y) 0 / 2) = u
          rw [y3, neg_neg])
        refine ⟨3, (t, y), (tile₁ ⟨⟨h1, h2.le⟩, ⟨y0, y1⟩, fun h => ⟨?_, h2⟩⟩).2, fun h => absurd h (by decide),
          congrArg Prod.snd e', zero (congrArg Prod.fst e')⟩
        linarith [y2 h]
    · have ht : 0 < t := h1.lt_of_ne fun h => h5 hu h.symm
      have := mpos ht h2
      exact axis ht (by linarith) (by linarith)
    · by_cases c : t ≤ u / 8
      · obtain ⟨g1, g2, g3⟩ := b8 hu h1 c
        have hm : 1 - u ≠ 1 := by linarith
        have e' : T 0 (1 - u, 8 * t / u) = (t, u) := by
          refine (a₀ (by linarith)).1.trans ?_
          rw [sub_sub_cancel, g3]
        exact ⟨0, _, tile₀ n0 ⟨by linarith, by linarith⟩ ⟨g1, g2⟩ hm, fun _ => hm, congrArg Prod.snd e',
          zero (congrArg Prod.fst e')⟩
      by_cases c' : 1 - t ≤ u / 8
      · obtain ⟨g1, g2, g3⟩ := b8 hu (by linarith : 0 ≤ 1 - t) c'
        have hm : 1 - u ≠ 1 := by linarith
        have e' : T 2 (1 - u, 8 * (1 - t) / u) = (t - 1, u) := by
          refine (a₀ (by linarith)).2.trans ?_
          rw [sub_sub_cancel, g3]; exact Prod.ext (by dsimp only; ring) rfl
        exact ⟨2, _, tile₀ n2 ⟨by linarith, by linarith⟩ ⟨g1, g2⟩ hm, fun _ => hm, congrArg Prod.snd e',
          -1, (congrArg Prod.fst e').trans (by push_cast; ring)⟩
      rw [not_le] at c c'
      have ht : 0 < t := by linarith
      by_cases c'' : u ≤ min t (1 - t) / 8
      · exact axis ht (by linarith [mpos ht h2]) c''
      · rw [not_le] at c''
        -- The triangle 1.
        obtain ⟨θ, y, t1, e'⟩ : ∃ θ y, ((0 ≤ θ ∧ θ ≤ 1) ∧ (0 ≤ y ∧ y < 1) ∧ (y = 0 → 0 < θ ∧ θ < 1)) ∧
            T₁ (θ, y) = (t, u) := by
          have p := mpos ht h2
          rcases le_total t (u / 4) with q | q
          · refine ⟨2 * t - u / 4, u, ⟨⟨by linarith, by linarith⟩, ⟨hu.le, h4⟩, fun h => absurd h hu.ne'⟩, ?_⟩
            have ml := min_le_left (2 * t - u / 4) (1 - (2 * t - u / 4))
            refine Prod.ext ?_ ?_
            · change 2 * t - u / 4 + max (u / 4 - (2 * t - u / 4)) 0 / 2 - max (u / 4 - (1 - (2 * t - u / 4))) 0 / 2 = t
              rw [max_eq_left (by linarith), max_eq_right (by linarith)]; ring
            · change u + max (min (2 * t - u / 4) (1 - (2 * t - u / 4)) / 4 - u) 0 / 2 = u
              rw [max_eq_right (by linarith)]; ring
          · rcases le_total (1 - t) (u / 4) with q' | q'
            · refine ⟨2 * t - 1 + u / 4, u, ⟨⟨by linarith, by linarith⟩, ⟨hu.le, h4⟩, fun h => absurd h hu.ne'⟩,
                ?_⟩
              have mr := min_le_right (2 * t - 1 + u / 4) (1 - (2 * t - 1 + u / 4))
              refine Prod.ext ?_ ?_
              · change 2 * t - 1 + u / 4 + max (u / 4 - (2 * t - 1 + u / 4)) 0 / 2 -
                  max (u / 4 - (1 - (2 * t - 1 + u / 4))) 0 / 2 = t
                rw [max_eq_right (by linarith), max_eq_left (by linarith)]; ring
              · change u + max (min (2 * t - 1 + u / 4) (1 - (2 * t - 1 + u / 4)) / 4 - u) 0 / 2 = u
                rw [max_eq_right (by linarith)]; ring
            · rcases le_total (min t (1 - t) / 4) u with q'' | q''
              · refine ⟨t, u, ⟨⟨h1, h2.le⟩, ⟨hu.le, h4⟩, fun _ => ⟨ht, h2⟩⟩, ?_⟩
                refine Prod.ext ?_ ?_
                · change t + max (u / 4 - t) 0 / 2 - max (u / 4 - (1 - t)) 0 / 2 = t
                  rw [max_eq_right (by linarith), max_eq_right (by linarith)]; ring
                · change u + max (min t (1 - t) / 4 - u) 0 / 2 = u
                  rw [max_eq_right (by linarith)]; ring
              · refine ⟨t, 2 * u - min t (1 - t) / 4, ⟨⟨h1, h2.le⟩, ⟨by linarith, by linarith⟩, fun _ => ⟨ht, h2⟩⟩,
                  ?_⟩
                refine Prod.ext ?_ ?_
                · change t + max ((2 * u - min t (1 - t) / 4) / 4 - t) 0 / 2 -
                    max ((2 * u - min t (1 - t) / 4) / 4 - (1 - t)) 0 / 2 = t
                  rw [max_eq_right (by linarith), max_eq_right (by linarith)]; ring
                · change 2 * u - min t (1 - t) / 4 + max (min t (1 - t) / 4 - (2 * u - min t (1 - t) / 4)) 0 / 2 = u
                  rw [max_eq_left (by linarith)]; ring
        exact ⟨1, (θ, y), (tile₁ t1).1, fun h => absurd h (by decide), congrArg Prod.snd e',
          zero (congrArg Prod.fst e')⟩
  · intro s d s' d' hd hd' h1 h1' e2 e1
    rcases le_total s s' with h | h
    · exact fib s d s' d' h hd hd' h1 h1' e2 e1
    · have := fib s' d' s d h hd' hd h1' h1 e2.symm (by
        obtain ⟨n, e⟩ := e1; exact ⟨-n, by push_cast; linarith⟩)
      rcases this with e | e | e
      · exact .inl e.symm
      · exact .inr (.inr e)
      · exact .inr (.inl e)
  · have zero : ∀ {x x' : ℝ}, x = x' → ∃ n : ℤ, x = x' + n := fun h => ⟨0, by push_cast; linarith⟩
    have one : ∀ {x x' : ℝ}, x = x' + 1 → ∃ n : ℤ, x = x' + n := fun h => ⟨1, by push_cast; linarith⟩
    intro s d s' d' hd hd' hg
    cases hg with
    | left y =>
      obtain ⟨-, ⟨y0, y1⟩, h⟩ := tile₁' (.inl rfl) hd
      have y0' : 0 < y := y0.lt_of_ne fun h' => absurd (h h'.symm).1 (lt_irrefl _)
      have e : T₁ (0, y) = (y / 8, y) := by
        refine Prod.ext ?_ ?_
        · change 0 + max (y / 4 - 0) 0 / 2 - max (y / 4 - (1 - 0)) 0 / 2 = y / 8
          rw [max_eq_left (by linarith), max_eq_right (by linarith)]; ring
        · change y + max (min 0 (1 - 0) / 4 - y) 0 / 2 = y
          rw [min_eq_left (by norm_num), max_eq_right (by linarith)]; ring
      have e' : T₀ (1 - y, 1) = (y / 8, y) := by
        rw [(a₀ (by linarith)).1, sub_sub_cancel, one_mul]
      exact ⟨congrArg Prod.snd (e.trans e'.symm), zero (congrArg Prod.fst (e.trans e'.symm))⟩
    | right y =>
      obtain ⟨-, ⟨y0, y1⟩, h⟩ := tile₁' (.inl rfl) hd
      have y0' : 0 < y := y0.lt_of_ne fun h' => absurd (h h'.symm).2 (lt_irrefl _)
      have e : T₁ (1, y) = (1 - y / 8, y) := by
        refine Prod.ext ?_ ?_
        · change 1 + max (y / 4 - 1) 0 / 2 - max (y / 4 - (1 - 1)) 0 / 2 = 1 - y / 8
          rw [max_eq_right (by linarith), max_eq_left (by linarith)]; ring
        · change y + max (min 1 (1 - 1) / 4 - y) 0 / 2 = y
          rw [min_eq_right (by norm_num), max_eq_right (by linarith)]; ring
      have e' : T₂ (1 - y, 1) = (-(y / 8), y) := by
        rw [(a₀ (by linarith)).2, sub_sub_cancel, one_mul]
      refine ⟨(congrArg Prod.snd e).trans (congrArg Prod.snd e').symm, one ?_⟩
      exact (congrArg Prod.fst e).trans (.trans (by dsimp only; ring) (congrArg (·.1 + 1) e').symm)
    | low θ =>
      obtain ⟨-, -, h⟩ := tile₁' (.inl rfl) hd
      obtain ⟨h1, h2⟩ := h rfl
      have p := mpos h1 h2
      have e : T₁ (θ, 0) = (θ, min θ (1 - θ) / 8) := by
        refine Prod.ext ?_ ?_
        · change θ + max (0 / 4 - θ) 0 / 2 - max (0 / 4 - (1 - θ)) 0 / 2 = θ
          rw [max_eq_right (by linarith), max_eq_right (by linarith)]; ring
        · change 0 + max (min θ (1 - θ) / 4 - 0) 0 / 2 = _
          rw [max_eq_left (by linarith)]; ring
      have e' : T₀ (1 + θ, 1) = (θ, min θ (1 - θ) / 8) := by
        rw [(b₀ (by linarith) (by linarith)).1, one_mul, add_sub_cancel_left,
          show 2 - (1 + θ) = 1 - θ by ring]
      exact ⟨congrArg Prod.snd (e.trans e'.symm), zero (congrArg Prod.fst (e.trans e'.symm))⟩
    | loop θ =>
      obtain ⟨-, -, h⟩ := tile₁' (.inr rfl) hd
      obtain ⟨h1, h2⟩ := h rfl
      have p := mpos h1 h2
      have e : T₃ (θ, 0) = (θ, -(min θ (1 - θ) / 8)) := by
        refine Prod.ext rfl ?_
        change -(0 + max (min θ (1 - θ) / 4 - 0) 0 / 2) = _
        rw [max_eq_left (by linarith)]; ring
      have e' : T₂ (1 + θ, 1) = (θ, -(min θ (1 - θ) / 8)) := by
        rw [(b₀ (by linarith) (by linarith)).2, one_mul, add_sub_cancel_left,
          show 2 - (1 + θ) = 1 - θ by ring]
      exact ⟨congrArg Prod.snd (e.trans e'.symm), zero (congrArg Prod.fst (e.trans e'.symm))⟩
    | ray y =>
      refine ⟨?_, -1, ?_⟩
      · change -(y + max (min 0 (1 - 0) / 4 - y) 0 / 2) = -(y + max (min 1 (1 - 1) / 4 - y) 0 / 2)
        norm_num
      · change (0 : ℝ) = 1 + _
        push_cast; ring
    | mid m =>
      have e : T₀ (m, 0) = T₂ (m, 0) := by
        simp only [T₀, T₂, zero_mul, zero_div, add_zero, sub_zero]
      exact ⟨congrArg Prod.snd e, zero (congrArg Prod.fst e)⟩

end QOU.Core.SimplexGluing

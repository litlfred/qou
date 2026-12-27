import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# SimplexGluing: a triangle as a rectangle with its base folded

* `exists_zip_maps`: continuous maps `ξ`, `σ` on the unit square. They take the point `(X, Y)`, where `X` is the distance
  from the axis of a triangle and `Y` the distance from its apex, to the point `(ξ, σ)` of a rectangle whose base
  `σ = 0` is folded at the middle point `ξ = 0`. The apex `Y = 0` goes to the end `ξ = 1` of the base, the lower half of
  the axis to the base, and the side `Y = 1` is fixed.

Archimedean step: T3 `exists_zip_maps`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- **A triangle is a rectangle with its base folded.** -/
theorem exists_zip_maps : ∃ ξ σ : ℝ → ℝ → ℝ, Continuous (fun p : ℝ × ℝ => ξ p.1 p.2) ∧
    Continuous (fun p : ℝ × ℝ => σ p.1 p.2) ∧
    (∀ X Y, 0 ≤ X → X ≤ 1 → 0 ≤ Y → Y ≤ 1 → (0 ≤ ξ X Y ∧ ξ X Y ≤ 1 ∧ 0 ≤ σ X Y ∧ σ X Y ≤ 1) ∧
      (σ X Y = 1 ↔ Y = 1) ∧ (Y = 1 → ξ X Y = X) ∧ (σ X Y = 0 → Y = 0 ∨ X = 0) ∧ (X = 0 → σ X Y = 0 ∨ ξ X Y = 0) ∧ (Y = 0 → ξ X Y = 1 ∧ σ X Y = 0) ∧
      (ξ X Y = 1 → X = 1 ∨ Y = 0) ∧ (X = 1 → ξ X Y = 1) ∧ (ξ X Y = 0 → X = 0) ∧
      ∀ X' Y', 0 ≤ X' → X' ≤ 1 → 0 ≤ Y' → Y' ≤ 1 → ξ X Y = ξ X' Y' → σ X Y = σ X' Y' →
        (Y = 0 ∧ Y' = 0) ∨ (X = X' ∧ Y = Y')) ∧
    ∀ x s, 0 ≤ x → x ≤ 1 → 0 ≤ s → s ≤ 1 → ∃ X Y, 0 ≤ X ∧ X ≤ 1 ∧ 0 ≤ Y ∧ Y ≤ 1 ∧ ξ X Y = x ∧ σ X Y = s := by
  let T : ℝ → ℝ → ℝ := fun X Y => 2 * Y / (1 + |X|)
  have pos : ∀ X : ℝ, 0 < 1 + |X| := fun X => by linarith [abs_nonneg X]
  have cT : Continuous fun p : ℝ × ℝ => T p.1 p.2 :=
    (continuous_const.mul continuous_snd).div (continuous_const.add continuous_fst.abs) fun p => (pos p.1).ne'
  let ξ : ℝ → ℝ → ℝ := fun X Y => max X (1 - T X Y * (1 - X))
  let σ : ℝ → ℝ → ℝ := fun X Y => max (X * T X Y) (2 * Y - 1)
  have hT : ∀ {X Y : ℝ}, 0 ≤ X → 2 * Y = T X Y * (1 + X) := fun {X Y} h => by
    have := pos X
    change 2 * Y = 2 * Y / (1 + |X|) * (1 + X)
    rw [abs_of_nonneg h] at this ⊢
    exact (div_mul_cancel₀ _ this.ne').symm
  have T0 : ∀ {X Y : ℝ}, 0 ≤ Y → 0 ≤ T X Y := fun h => div_nonneg (by linarith) (pos _).le
  -- The two regions.
  have lo : ∀ {X Y : ℝ}, 0 ≤ X → X ≤ 1 → T X Y ≤ 1 → ξ X Y = 1 - T X Y * (1 - X) ∧ σ X Y = X * T X Y :=
    fun {X Y} h h1 ht => ⟨max_eq_right (by nlinarith), max_eq_left (by rw [hT h]; nlinarith)⟩
  have hi : ∀ {X Y : ℝ}, 0 ≤ X → X ≤ 1 → 1 ≤ T X Y → ξ X Y = X ∧ σ X Y = T X Y * (1 + X) - 1 :=
    fun {X Y} h h1 ht => ⟨max_eq_left (by nlinarith), by rw [← hT h]; exact max_eq_right (by rw [hT h]; nlinarith)⟩
  refine ⟨ξ, σ, continuous_fst.max (continuous_const.sub (cT.mul (continuous_const.sub continuous_fst))),
    (continuous_fst.mul cT).max ((continuous_const.mul continuous_snd).sub continuous_const), ?_, ?_⟩
  · intro X Y X0 X1 Y0 Y1
    have t0 := T0 (X := X) Y0
    have e := hT (Y := Y) X0
    have tz : Y = 0 → T X Y = 0 := fun h => by
      change 2 * Y / _ = 0
      rw [h, mul_zero, zero_div]
    have inj : ∀ X' Y', 0 ≤ X' → X' ≤ 1 → 0 ≤ Y' → Y' ≤ 1 → ξ X Y = ξ X' Y' → σ X Y = σ X' Y' →
        (Y = 0 ∧ Y' = 0) ∨ (X = X' ∧ Y = Y') := by
      intro X' Y' X0' X1' Y0' Y1' h1 h2
      have t0' := T0 (X := X') Y0'
      have e' := hT (Y := Y') X0'
      rcases le_total (T X Y) 1 with h | h <;> rcases le_total (T X' Y') 1 with h' | h'
      · rw [(lo X0 X1 h).1, (lo X0' X1' h').1] at h1
        rw [(lo X0 X1 h).2, (lo X0' X1' h').2] at h2
        have ht : T X Y = T X' Y' := by linarith
        rcases t0.eq_or_lt with z | z
        · left
          rw [← ht] at e'
          rw [← z] at e e'
          constructor <;> linarith
        · right
          rw [← ht] at h2 e'
          have : X = X' := mul_right_cancel₀ z.ne' h2
          subst this
          exact ⟨rfl, by linarith⟩
      · rw [(lo X0 X1 h).1, (hi X0' X1' h').1] at h1
        rw [(lo X0 X1 h).2, (hi X0' X1' h').2] at h2
        have : T X' Y' = 1 := le_antisymm (by nlinarith) h'
        rw [this] at h2 e'
        have ht : T X Y = 1 := by linarith
        rw [ht] at h1 e
        have : X = X' := by linarith
        subst this
        exact .inr ⟨rfl, by linarith⟩
      · rw [(hi X0 X1 h).1, (lo X0' X1' h').1] at h1
        rw [(hi X0 X1 h).2, (lo X0' X1' h').2] at h2
        have : T X Y = 1 := le_antisymm (by nlinarith) h
        rw [this] at h2 e
        have ht : T X' Y' = 1 := by linarith
        rw [ht] at h1 e'
        have : X = X' := by linarith
        subst this
        exact .inr ⟨rfl, by linarith⟩
      · rw [(hi X0 X1 h).1, (hi X0' X1' h').1] at h1
        rw [(hi X0 X1 h).2, (hi X0' X1' h').2] at h2
        subst h1
        exact .inr ⟨rfl, by linarith⟩
    rcases le_total (T X Y) 1 with h | h
    · obtain ⟨h1, h2⟩ := lo X0 X1 h
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, inj⟩ <;> try rw [h1] <;> try rw [h2]
      · refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩
      · constructor <;> intro h3 <;> nlinarith
      · intro h3; nlinarith
      · intro h3
        rcases mul_eq_zero.1 (h2.symm.trans h3) with h4 | h4
        · exact .inr h4
        · left; rw [h4] at e; linarith
      · intro h3; left; rw [h3, zero_mul]
      · intro h3
        rw [tz h3]; constructor <;> ring
      · intro h3
        have : T X Y * (1 - X) = 0 := by linarith
        rcases mul_eq_zero.1 this with h4 | h4
        · right; rw [h4] at e; linarith
        · left; linarith
      · intro h3; rw [h3]; ring
      · intro h3; nlinarith
    · obtain ⟨h1, h2⟩ := hi X0 X1 h
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, inj⟩
      · rw [h1, h2]; exact ⟨X0, X1, by nlinarith, by linarith⟩
      · rw [h2]; constructor <;> intro h3 <;> linarith
      · intro _; exact h1
      · intro h3
        right; rw [h2] at h3; nlinarith
      · intro h3; right; rw [h1]; exact h3
      · intro h3; rw [tz h3] at h; exact absurd h (by norm_num)
      · intro h3; rw [h1] at h3; exact .inl h3
      · intro h3; rw [h1]; exact h3
      · intro h3; rw [h1] at h3; exact h3
  · intro x s x0 x1 s0 s1
    have key : ∀ X t : ℝ, 0 ≤ X → T X (t * (1 + X) / 2) = t := fun X t h => by
      have := pos X
      change 2 * (t * (1 + X) / 2) / (1 + |X|) = t
      rw [abs_of_nonneg h] at this ⊢
      rw [mul_div_cancel₀ _ two_ne_zero, mul_div_assoc, div_self this.ne', mul_one]
    rcases le_total (s + (1 - x)) 1 with h | h
    · rcases (show 0 ≤ s + (1 - x) by linarith).eq_or_lt with z | z
      · refine ⟨1, 0, zero_le_one, le_rfl, le_rfl, zero_le_one, ?_⟩
        have tz : T 1 0 = 0 := by change 2 * 0 / _ = (0 : ℝ); rw [mul_zero, zero_div]
        obtain ⟨h1, h2⟩ := lo (X := 1) (Y := 0) zero_le_one le_rfl (by rw [tz]; exact zero_le_one)
        rw [h1, h2, tz]
        constructor <;> linarith
      · have hd := div_mul_cancel₀ s z.ne'
        have d0 : 0 ≤ s / (s + (1 - x)) := div_nonneg s0 z.le
        have d1 : s / (s + (1 - x)) ≤ 1 := (div_le_one z).2 (by linarith)
        generalize s / (s + (1 - x)) = X at hd d0 d1
        refine ⟨X, (s + (1 - x)) * (1 + X) / 2, d0, d1, by nlinarith, by nlinarith, ?_⟩
        obtain ⟨h1, h2⟩ := lo d0 d1 (Y := (s + (1 - x)) * (1 + X) / 2) (by rw [key _ _ d0]; exact h)
        rw [h1, h2, key _ _ d0]
        constructor <;> nlinarith
    · have p := pos x
      rw [abs_of_nonneg x0] at p
      have hd := div_mul_cancel₀ (1 + s) p.ne'
      have hk := key x ((1 + s) / (1 + x)) x0
      rw [hd] at hk
      obtain ⟨h1, h2⟩ := hi x0 x1 (Y := (1 + s) / 2) (by rw [hk]; exact (one_le_div p).2 (by linarith))
      exact ⟨x, (1 + s) / 2, x0, x1, by linarith, by linarith, h1, by rw [h2, hk, hd]; ring⟩

end QOU.Core.SimplexGluing

import QOU.Transcendental.SimplexGluing.CrossingBoth
import QOU.Transcendental.SimplexGluing.EndStraight
import QOU.Transcendental.SimplexGluing.PillowMap
import QOU.Transcendental.SimplexGluing.RowDrawing

/-!
# SimplexGluing: the two ends of a word as linear images of one drawing

* `lastSlope b`: the slope `(2, 1)` or `(1, 2)` of the curves along which the last row is folded.
* `exists_word_map`: the linear maps that take the drawing `flipDraw₁` of the letter `false` to the drawing of the
  first row and to that of the last row of a word, together with the slopes of the curves `2 x + y = const` after these
  maps. For the first row the slope is `(1, -1)`, for the last row it is `wordSlope`.

Archimedean step: T3 `exists_word_map`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- The slope of the curves along which the last row is folded. -/
def lastSlope (b : Bool) : ℤ × ℤ := if b then (1, 2) else (2, 1)

/-- **The ends of a word are linear images of one drawing.** -/
theorem exists_word_map (ℓ : ℕ → Bool) (m : ℕ) (b₀ b₁ : Bool) :
    (∃ T : Pillowcase ℝ ≃ Pillowcase ℝ, (Continuous T ∧ Continuous T.symm) ∧ (∀ z, (T z).IsCorner ↔ z.IsCorner) ∧
      (∃ (σ : Fin 4 ≃ Fin 4) (π : Fin 4 → Equiv.Perm (Fin 3)), (∀ s, σ (foldφ₀ b₀ s) = foldφ₁ false (σ s)) ∧
        (∀ s, π (foldφ₀ b₀ s) * foldτ₀ b₀ s = foldτ₁ false (σ s) * π s) ∧ ∀ s (a : Point (Fin 3) ℝ 2),
          Pillowcase.mk (crossDraw₂ b₀ s a.coord) = T (Pillowcase.mk (flipDraw₁ (σ s) (a.map (π s)).coord))) ∧
      ∀ z z', Pillowcase.slopeSetoid ℝ 1 (-1) (T z) (T z') ↔ Pillowcase.slopeSetoid ℝ 2 1 z z') ∧
    ∃ T : Pillowcase ℝ ≃ Pillowcase ℝ, (Continuous T ∧ Continuous T.symm) ∧ (∀ z, (T z).IsCorner ↔ z.IsCorner) ∧
      (∃ (σ : Fin 4 ≃ Fin 4) (π : Fin 4 → Equiv.Perm (Fin 3)), (∀ s, σ (foldφ₁ b₁ s) = foldφ₁ false (σ s)) ∧
        (∀ s, π (foldφ₁ b₁ s) * foldτ₁ b₁ s = foldτ₁ false (σ s) * π s) ∧ ∀ s (a : Point (Fin 3) ℝ 2),
          Pillowcase.mk (shearWord ℓ m (crossDraw₁ b₁ s a.coord)) =
            T (Pillowcase.mk (flipDraw₁ (σ s) (a.map (π s)).coord))) ∧
      ∀ z z', Pillowcase.slopeSetoid ℝ (wordSlope ℓ m (lastSlope b₁)).1 (wordSlope ℓ m (lastSlope b₁)).2 (T z) (T z') ↔
        Pillowcase.slopeSetoid ℝ 2 1 z z' := by
  have c1 : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
  have c2 : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
  -- A linear map with integral coefficients and its inverse.
  have lin : ∀ a b c d a' b' c' d' : ℤ, a' * a + b' * c = 1 → a' * b + b' * d = 0 → c' * a + d' * c = 0 →
      c' * b + d' * d = 1 → a * a' + b * c' = 1 → a * b' + b * d' = 0 → c * a' + d * c' = 0 → c * b' + d * d' = 1 →
      ∃ T : Pillowcase ℝ ≃ Pillowcase ℝ, (Continuous T ∧ Continuous T.symm) ∧ (∀ z, (T z).IsCorner ↔ z.IsCorner) ∧
        (∀ x : ℝ × ℝ, T (Pillowcase.mk x) = Pillowcase.mk (a * x.1 + b * x.2, c * x.1 + d * x.2)) ∧
        ∀ (k : ℤ × ℤ) z z', Pillowcase.slopeSetoid ℝ (k.1 * a' + k.2 * c') (k.1 * b' + k.2 * d') (T z) (T z') ↔
          Pillowcase.slopeSetoid ℝ k.1 k.2 z z' := by
    intro a b c d a' b' c' d' h1 h2 h3 h4 h5 h6 h7 h8
    have r : ∀ {p q : ℤ}, p = q → (p : ℝ) = q := fun h => congrArg _ h
    have g1 := r h1; have g2 := r h2; have g3 := r h3; have g4 := r h4
    have g5 := r h5; have g6 := r h6; have g7 := r h7; have g8 := r h8
    push_cast at g1 g2 g3 g4 g5 g6 g7 g8
    let f : ℝ × ℝ ≃ ℝ × ℝ := ⟨fun x => (a * x.1 + b * x.2, c * x.1 + d * x.2),
      fun x => (a' * x.1 + b' * x.2, c' * x.1 + d' * x.2),
      fun x => Prod.ext (by dsimp only; linear_combination x.1 * g1 + x.2 * g2)
        (by dsimp only; linear_combination x.1 * g3 + x.2 * g4),
      fun x => Prod.ext (by dsimp only; linear_combination x.1 * g5 + x.2 * g6)
        (by dsimp only; linear_combination x.1 * g7 + x.2 * g8)⟩
    have cl : ∀ a b c d : ℤ, Continuous fun x : ℝ × ℝ => ((a : ℝ) * x.1 + b * x.2, (c : ℝ) * x.1 + d * x.2) :=
      fun a b c d => ((continuous_const.mul c1).add (continuous_const.mul c2)).prodMk
        ((continuous_const.mul c1).add (continuous_const.mul c2))
    obtain ⟨T, cT, cT', hT, hx, hk⟩ := exists_pillow_map f (cl a b c d) (cl a' b' c' d')
      (fun h => h.linear a b c d) (fun h => h.linear a' b' c' d') (fun x => by
        rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
        constructor
        · rintro ⟨m, n, e⟩
          refine ⟨a' * m + b' * n, c' * m + d' * n, ?_⟩
          rw [← f.symm_apply_apply x, e]
          exact Prod.ext (by push_cast; rfl) (by push_cast; rfl)
        · rintro ⟨m, n, rfl⟩
          exact ⟨a * m + b * n, c * m + d * n, Prod.ext (by push_cast; rfl) (by push_cast; rfl)⟩)
    refine ⟨T, ⟨cT, cT'⟩, hT, hx, fun k z z' => hk k (k.1 * a' + k.2 * c', k.1 * b' + k.2 * d') (fun x => ?_) z z'⟩
    change ((k.1 * a' + k.2 * c' : ℤ) : ℝ) * (a * x.1 + b * x.2) + ((k.1 * b' + k.2 * d' : ℤ) : ℝ) *
      (c * x.1 + d * x.2) = _
    push_cast
    linear_combination (k.1 * x.1 : ℝ) * g1 + (k.1 * x.2 : ℝ) * g2 + (k.2 * x.1 : ℝ) * g3 + (k.2 * x.2 : ℝ) * g4
  -- The product of the shears.
  have word : ∃ T : Pillowcase ℝ ≃ Pillowcase ℝ, (Continuous T ∧ Continuous T.symm) ∧
      (∀ z, (T z).IsCorner ↔ z.IsCorner) ∧ (∀ x, T (Pillowcase.mk x) = Pillowcase.mk (shearWord ℓ m x)) ∧
        ∀ k z z', Pillowcase.slopeSetoid ℝ (wordSlope ℓ m k).1 (wordSlope ℓ m k).2 (T z) (T z') ↔
          Pillowcase.slopeSetoid ℝ k.1 k.2 z z' := by
    induction m with
    | zero => exact ⟨Equiv.refl _, ⟨continuous_id, continuous_id⟩, fun _ => Iff.rfl, fun _ => rfl, fun _ _ _ => Iff.rfl⟩
    | succ m ih =>
      obtain ⟨T, ⟨cT, cT'⟩, hT, hx, hk⟩ := ih
      have one : ∃ U : Pillowcase ℝ ≃ Pillowcase ℝ, (Continuous U ∧ Continuous U.symm) ∧
          (∀ z, (U z).IsCorner ↔ z.IsCorner) ∧
          (∀ x, U (Pillowcase.mk x) = Pillowcase.mk (crossShear (ℓ (m + 1)) x)) ∧
            ∀ k z z', Pillowcase.slopeSetoid ℝ (shearSlope (ℓ (m + 1)) k).1 (shearSlope (ℓ (m + 1)) k).2 (U z) (U z') ↔
              Pillowcase.slopeSetoid ℝ k.1 k.2 z z' := by
        cases ℓ (m + 1) with
        | false =>
          obtain ⟨U, a, b, c, d⟩ := lin 1 0 (-1) 1 1 0 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
            (by norm_num) (by norm_num) (by norm_num) (by norm_num)
          refine ⟨U, a, b, fun x => (c x).trans (congrArg _ ?_), fun k z z' => ?_⟩
          · exact Prod.ext (by change _ = x.1; push_cast; ring) (by change _ = x.2 - x.1; push_cast; ring)
          · have := d k z z'
            rwa [show k.1 * 1 + k.2 * 1 = k.1 + k.2 by ring, show k.1 * 0 + k.2 * 1 = k.2 by ring] at this
        | true =>
          obtain ⟨U, a, b, c, d⟩ := lin 1 (-1) 0 1 1 1 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
            (by norm_num) (by norm_num) (by norm_num) (by norm_num)
          refine ⟨U, a, b, fun x => (c x).trans (congrArg _ ?_), fun k z z' => ?_⟩
          · exact Prod.ext (by change _ = x.1 - x.2; push_cast; ring) (by change _ = x.2; push_cast; ring)
          · have := d k z z'
            rwa [show k.1 * 1 + k.2 * 0 = k.1 by ring, show k.1 * 1 + k.2 * 1 = k.1 + k.2 by ring] at this
      obtain ⟨U, ⟨cU, cU'⟩, hU, ux, uk⟩ := one
      exact ⟨U.trans T, ⟨cT.comp cU, cU'.comp cT'⟩, fun z => (hT _).trans (hU _),
        fun x => (congrArg T (ux x)).trans (hx _), fun k z z' => (hk _ _ _).trans (uk _ _ _)⟩
  have sum : ∀ a : Point (Fin 3) ℝ 2, a.coord 0 + a.coord 1 + a.coord 2 = 1 := fun a => by
    rw [← Fin.sum_univ_three]; exact a.sum_eq
  let s01 : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  let π₀ : Fin 4 → Equiv.Perm (Fin 3) := ![Equiv.swap 0 2, s01, finRotate 3, s01]
  let σ₁ : Fin 4 ≃ Fin 4 := ⟨![3, 2, 0, 1], ![2, 3, 1, 0], by decide, by decide⟩
  have ss : ∀ a : Point (Fin 3) ℝ 2, (a.map s01).map s01 = a.map 1 := fun a =>
    Point.ext (funext fun i => congrArg a.coord (by revert i; decide))
  have m1 : ∀ a : Point (Fin 3) ℝ 2, a.map 1 = a := fun a => rfl
  -- The first row for the letter `false`.
  obtain ⟨T₀, cT₀, hT₀, x₀, k₀⟩ := lin 1 0 (-1) (-1) 1 0 (-1) (-1) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have f₀ : ∀ s (a : Point (Fin 3) ℝ 2), Pillowcase.mk (flipDraw₂ s a.coord) =
      T₀ (Pillowcase.mk (flipDraw₁ s (a.map (π₀ s)).coord)) := by
    intro s a
    have as := sum a
    rw [x₀]
    refine Pillowcase.mk_eq_iff.2 (PillowRel.symm ⟨0, 1, .inl ?_⟩)
    push_cast
    rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
    · change a.coord 1 + a.coord 2 = 1 * (a.coord 2 + a.coord 1) + 0 * a.coord 1 + 2 * 0 ∧
        2 * a.coord 0 + a.coord 2 = -1 * (a.coord 2 + a.coord 1) + -1 * a.coord 1 + 2 * 1
      constructor <;> linarith
    · change 2 * a.coord 2 + a.coord 0 + a.coord 1 =
          1 * (2 * a.coord 2 + a.coord 1 + a.coord 0) + 0 * a.coord 0 + 2 * 0 ∧
        a.coord 1 = -1 * (2 * a.coord 2 + a.coord 1 + a.coord 0) + -1 * a.coord 0 + 2 * 1
      constructor <;> linarith
    · change (1 - |a.coord 2 - a.coord 0| + a.coord 1) / 2 =
          1 * ((1 - |a.coord 2 - a.coord 0| + a.coord 1) / 2) + 0 * (2 * a.coord 2 + a.coord 1) + 2 * 0 ∧
        2 - (1 - |a.coord 2 - a.coord 0| + a.coord 1) / 2 - (2 * a.coord 2 + a.coord 1) =
          -1 * ((1 - |a.coord 2 - a.coord 0| + a.coord 1) / 2) + -1 * (2 * a.coord 2 + a.coord 1) + 2 * 1
      constructor <;> ring
    · change (1 - |a.coord 0 - a.coord 1| - a.coord 2) / 2 =
          1 * ((1 - |a.coord 1 - a.coord 0| - a.coord 2) / 2) + 0 * (2 * a.coord 1 + a.coord 2) + 2 * 0 ∧
        2 - (1 - |a.coord 0 - a.coord 1| - a.coord 2) / 2 - (2 * a.coord 1 + a.coord 2) =
          -1 * ((1 - |a.coord 1 - a.coord 0| - a.coord 2) / 2) + -1 * (2 * a.coord 1 + a.coord 2) + 2 * 1
      rw [abs_sub_comm (a.coord 1)]
      constructor <;> ring
  have k₀' : ∀ z z', Pillowcase.slopeSetoid ℝ 1 (-1) (T₀ z) (T₀ z') ↔ Pillowcase.slopeSetoid ℝ 2 1 z z' :=
    fun z z' => k₀ (2, 1) z z'
  -- The reflection in the diagonal.
  obtain ⟨U, ⟨cU, cU'⟩, hU, xU, kU⟩ := lin 0 (-1) (-1) 0 0 (-1) (-1) 0 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have xU' : ∀ x, U (Pillowcase.mk x) = Pillowcase.mk x.swap := fun x => by
    rw [xU]
    refine Pillowcase.mk_eq_iff.2 ⟨0, 0, .inr ⟨?_, ?_⟩⟩
    · change x.2 = _; push_cast; ring
    · change x.1 = _; push_cast; ring
  have neg : ∀ z z', Pillowcase.slopeSetoid ℝ (-1) (-2) z z' ↔ Pillowcase.slopeSetoid ℝ 1 2 z z' := fun z z' =>
    exists_congr fun x => exists_congr fun x' => and_congr Iff.rfl (and_congr Iff.rfl (by
      push_cast
      constructor <;> intro h <;> linarith))
  constructor
  · cases b₀ with
    | false =>
      exact ⟨T₀, cT₀, hT₀, ⟨Equiv.refl _, π₀, by decide, by decide, f₀⟩, k₀'⟩
    | true =>
      refine ⟨T₀.trans U, ⟨cU.comp cT₀.1, cT₀.2.comp cU'⟩, fun z => (hU _).trans (hT₀ _),
        ⟨σ₁, ![1, finRotate 3, Equiv.swap 0 2, s01], by decide, by decide, fun s a => ?_⟩,
        fun z z' => (kU (1, -1) _ _).trans (k₀' z z')⟩
      change _ = U (T₀ _)
      rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
      · have := f₀ 3 (a.map s01)
        change _ = T₀ (Pillowcase.mk (flipDraw₁ 3 ((a.map s01).map s01).coord)) at this
        rw [ss] at this
        change _ = U (T₀ (Pillowcase.mk (flipDraw₁ 3 (a.map 1).coord)))
        rw [← this, xU']; rfl
      · change _ = U (T₀ (Pillowcase.mk (flipDraw₁ 2 (a.map (π₀ 2)).coord)))
        rw [← f₀, xU']; rfl
      · change _ = U (T₀ (Pillowcase.mk (flipDraw₁ 0 (a.map (π₀ 0)).coord)))
        rw [← f₀, xU']; rfl
      · change _ = U (T₀ (Pillowcase.mk (flipDraw₁ 1 (a.map (π₀ 1)).coord)))
        rw [← f₀, xU']; rfl
  · obtain ⟨T, ⟨cT, cT'⟩, hT, xT, kT⟩ := word
    cases b₁ with
    | false =>
      exact ⟨T, ⟨cT, cT'⟩, hT, ⟨Equiv.refl _, fun _ => 1, by decide, by decide, fun s a => (xT _).symm⟩,
        fun z z' => kT _ z z'⟩
    | true =>
      refine ⟨U.trans T, ⟨cT.comp cU, cU'.comp cT'⟩, fun z => (hT _).trans (hU _),
        ⟨σ₁, ![s01, s01, 1, 1], by decide, by decide, fun s a => ?_⟩,
        fun z z' => (kT _ _ _).trans ((neg _ _).symm.trans (kU (2, 1) z z'))⟩
      change _ = T (U _)
      rw [xU', xT]
      rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl <;> rfl

end QOU.Core.SimplexGluing

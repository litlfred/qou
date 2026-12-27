import QOU.Core.RowStart
import QOU.Transcendental.SimplexGluing.CrossingBoth
import QOU.Transcendental.SimplexGluing.EndStraight
import QOU.Transcendental.SimplexGluing.PillowMap

/-!
# SimplexGluing: the start of a row with the second flip of a crossing as a linear image

* `startSlope b`: the slope `(2, -1)` or `(1, -2)` of the curves along which such a row is folded at its start.
* `exists_start_map`: the linear map of the pillowcase that takes the drawing `flipDraw₁`, folded by `foldφ₁ false`, to
  the drawing `crossDraw₁ b`, folded by `foldφ₂ b`. For the letter `false` it is the reflection `(x, -y)`, for the letter
  `true` it is `(y, -x)`.

Archimedean step: T3 `exists_start_map`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- The slope of the curves along which a row that starts with the second flip of a crossing is folded. -/
def startSlope (b : Bool) : ℤ × ℤ := if b then (1, -2) else (2, -1)

/-- **The start of a row is a linear image of one drawing.** -/
theorem exists_start_map (b : Bool) :
    ∃ T : Pillowcase ℝ ≃ Pillowcase ℝ, (Continuous T ∧ Continuous T.symm) ∧ (∀ z, (T z).IsCorner ↔ z.IsCorner) ∧
      (∃ (σ : Fin 4 ≃ Fin 4) (π : Fin 4 → Equiv.Perm (Fin 3)), (∀ s, σ (foldφ₂ b s) = foldφ₁ false (σ s)) ∧
        (∀ s, π (foldφ₂ b s) * foldτ₂ b s = foldτ₁ false (σ s) * π s) ∧ ∀ s (a : Point (Fin 3) ℝ 2),
          Pillowcase.mk (crossDraw₁ b s a.coord) = T (Pillowcase.mk (flipDraw₁ (σ s) (a.map (π s)).coord))) ∧
      ∀ z z', Pillowcase.slopeSetoid ℝ (startSlope b).1 (startSlope b).2 (T z) (T z') ↔
        Pillowcase.slopeSetoid ℝ 2 1 z z' := by
  have c1 : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
  have c2 : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
  have sum : ∀ a : Point (Fin 3) ℝ 2, a.coord 0 + a.coord 1 + a.coord 2 = 1 := fun a => by
    rw [← Fin.sum_univ_three]; exact a.sum_eq
  let s01 : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  cases b with
  | false =>
    let f : ℝ × ℝ ≃ ℝ × ℝ := ⟨fun x => (x.1, -x.2), fun x => (x.1, -x.2), fun x => Prod.ext rfl (neg_neg _),
      fun x => Prod.ext rfl (neg_neg _)⟩
    have hf : ∀ {x y : ℝ × ℝ}, PillowRel x y → PillowRel (f x) (f y) := by
      rintro x y ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
      · exact ⟨m, -n, .inl ⟨h1, by change -y.2 = -x.2 + _; rw [h2]; push_cast; ring⟩⟩
      · exact ⟨m, -n, .inr ⟨h1, by change -y.2 = - -x.2 + _; rw [h2]; push_cast; ring⟩⟩
    have hc : ∀ x : ℝ × ℝ, (Pillowcase.mk x).IsCorner → (Pillowcase.mk (f x)).IsCorner := by
      intro x h
      obtain ⟨m, n, rfl⟩ := Pillowcase.isCorner_mk.1 h
      exact Pillowcase.isCorner_mk.2 ⟨m, -n, Prod.ext rfl (by push_cast; rfl)⟩
    obtain ⟨T, cT, cT', hT, hx, hk⟩ := exists_pillow_map f (c1.prodMk c2.neg) (c1.prodMk c2.neg) hf hf
      fun x => ⟨fun h => by have := hc _ h; rwa [show f (f x) = x from f.left_inv x] at this, hc x⟩
    refine ⟨T, ⟨cT, cT'⟩, hT, ⟨Equiv.swap 0 1, ![1, 1, s01, s01], by decide, by decide, fun s a => ?_⟩,
      hk (2, 1) (2, -1) fun x => by change ((2 : ℤ) : ℝ) * x.1 + ((-1 : ℤ) : ℝ) * -x.2 = _; push_cast; ring⟩
    have as := sum a
    rw [hx]
    rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
    · refine Pillowcase.mk_eq_iff.2 ⟨1, 0, .inr ⟨?_, ?_⟩⟩
      · change 2 * a.coord 2 + a.coord 0 + a.coord 1 = -(a.coord 0 + a.coord 1) + _; push_cast; linarith
      · change -a.coord 1 = -a.coord 1 + _; push_cast; ring
    · refine Pillowcase.mk_eq_iff.2 ⟨1, 0, .inr ⟨?_, ?_⟩⟩
      · change a.coord 0 + a.coord 1 = -(2 * a.coord 2 + a.coord 0 + a.coord 1) + _; push_cast; linarith
      · change -a.coord 1 = -a.coord 1 + _; push_cast; ring
    · refine Pillowcase.mk_eq_iff.2 ⟨0, -1, .inl ⟨?_, ?_⟩⟩
      · change (1 - |a.coord 1 - a.coord 0| + a.coord 2) / 2 = (1 - |a.coord 0 - a.coord 1| + a.coord 2) / 2 + _
        rw [abs_sub_comm]; push_cast; ring
      · change -(2 * a.coord 1 + a.coord 2) = 2 * a.coord 0 + a.coord 2 + _; push_cast; linarith
    · refine Pillowcase.mk_eq_iff.2 ⟨0, -1, .inl ⟨?_, ?_⟩⟩
      · change (1 - |a.coord 1 - a.coord 0| - a.coord 2) / 2 = (1 - |a.coord 0 - a.coord 1| - a.coord 2) / 2 + _
        rw [abs_sub_comm]; push_cast; ring
      · change -(2 * a.coord 1 + a.coord 2) = 2 * a.coord 0 + a.coord 2 + _; push_cast; linarith
  | true =>
    let f : ℝ × ℝ ≃ ℝ × ℝ := ⟨fun x => (x.2, -x.1), fun x => (-x.2, x.1), fun x => Prod.ext (neg_neg _) rfl,
      fun x => Prod.ext rfl (neg_neg _)⟩
    have hf : ∀ {x y : ℝ × ℝ}, PillowRel x y → PillowRel (f x) (f y) := by
      rintro x y ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
      · exact ⟨n, -m, .inl ⟨h2, by change -y.1 = -x.1 + _; rw [h1]; push_cast; ring⟩⟩
      · exact ⟨n, -m, .inr ⟨h2, by change -y.1 = - -x.1 + _; rw [h1]; push_cast; ring⟩⟩
    have hf' : ∀ {x y : ℝ × ℝ}, PillowRel x y → PillowRel (f.symm x) (f.symm y) := by
      rintro x y ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
      · exact ⟨-n, m, .inl ⟨by change -y.2 = -x.2 + _; rw [h2]; push_cast; ring, h1⟩⟩
      · exact ⟨-n, m, .inr ⟨by change -y.2 = - -x.2 + _; rw [h2]; push_cast; ring, h1⟩⟩
    obtain ⟨T, cT, cT', hT, hx, hk⟩ := exists_pillow_map f (c2.prodMk c1.neg) (c2.neg.prodMk c1) hf hf' fun x => by
      rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
      constructor
      · rintro ⟨m, n, e⟩
        refine ⟨-n, m, ?_⟩
        rw [← f.symm_apply_apply x, e]
        exact Prod.ext (by push_cast; rfl) rfl
      · rintro ⟨m, n, rfl⟩
        exact ⟨n, -m, Prod.ext rfl (by push_cast; rfl)⟩
    refine ⟨T, ⟨cT, cT'⟩, hT, ⟨⟨![3, 2, 1, 0], ![3, 2, 1, 0], by decide, by decide⟩, fun _ => 1, by decide, by decide,
      fun s a => ?_⟩, hk (2, 1) (1, -2) fun x => by
        change ((1 : ℤ) : ℝ) * x.2 + ((-2 : ℤ) : ℝ) * -x.1 = _; push_cast; ring⟩
    have as := sum a
    rw [hx]
    rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
    · refine Pillowcase.mk_eq_iff.2 ⟨1, 0, .inr ⟨?_, ?_⟩⟩
      · change 2 * a.coord 0 + a.coord 2 = -(2 * a.coord 1 + a.coord 2) + _; push_cast; linarith
      · change -((1 - |a.coord 0 - a.coord 1| - a.coord 2) / 2) = -((1 - |a.coord 1 - a.coord 0| - a.coord 2) / 2) + _
        rw [abs_sub_comm]; push_cast; ring
    · refine Pillowcase.mk_eq_iff.2 ⟨1, 0, .inr ⟨?_, ?_⟩⟩
      · change 2 * a.coord 0 + a.coord 2 = -(2 * a.coord 1 + a.coord 2) + _; push_cast; linarith
      · change -((1 - |a.coord 0 - a.coord 1| + a.coord 2) / 2) = -((1 - |a.coord 1 - a.coord 0| + a.coord 2) / 2) + _
        rw [abs_sub_comm]; push_cast; ring
    · refine Pillowcase.mk_eq_iff.2 ⟨0, -1, .inl ⟨?_, ?_⟩⟩
      · change a.coord 1 = a.coord 1 + _; push_cast; ring
      · change -(2 * a.coord 2 + a.coord 0 + a.coord 1) = a.coord 0 + a.coord 1 + _; push_cast; linarith
    · refine Pillowcase.mk_eq_iff.2 ⟨0, -1, .inl ⟨?_, ?_⟩⟩
      · change a.coord 1 = a.coord 1 + _; push_cast; ring
      · change -(a.coord 0 + a.coord 1) = 2 * a.coord 2 + a.coord 0 + a.coord 1 + _; push_cast; linarith

end QOU.Core.SimplexGluing

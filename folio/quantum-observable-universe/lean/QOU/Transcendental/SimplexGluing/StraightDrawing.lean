import QOU.Transcendental.SimplexGluing.Crossing
import QOU.Transcendental.SimplexGluing.PillowCell
import QOU.Transcendental.SimplexGluing.PillowFan

/-!
# SimplexGluing: a drawing in which the folding keeps the lines `2 x + y = const`

* `straightDraw`: a drawing of the row after the first flip of a crossing. It agrees with `flipDraw₁` on the triangles
  `0` and `1`; the triangles `2` and `3` are drawn as the partners of these two in the strips of `isFan_pillow`.
* `exists_straightening`: the two drawings differ by an isotopy.

Archimedean step: T3 `exists_straightening`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

open Point

/-- The row after the first flip, drawn along the lines `2 x + y = const`. -/
noncomputable def straightDraw (s : Fin 4) (a : Fin 3 → ℝ) : ℝ × ℝ :=
  ![(a 0 + a 1, a 1), (2 * a 2 + a 0 + a 1, a 1),
    (partner (2 * a 0 + 3 * a 2) (a 2), 2 * a 0 + 3 * a 2 - 2 * partner (2 * a 0 + 3 * a 2) (a 2)),
    (partner (2 * a 0 + a 2) (-a 2), 2 * a 0 + a 2 - 2 * partner (2 * a 0 + a 2) (-a 2))] s

/-- **The drawing can be straightened by an isotopy.** -/
theorem exists_straightening : ∃ W : OpenPillow ≃ OpenPillow, Continuous W ∧ Continuous W.symm ∧
    IsotopicMaps (id : OpenPillow → OpenPillow) W ∧ ∀ s (a : Point (Fin 3) ℝ 2) (z : OpenPillow),
      z.1 = Pillowcase.mk (flipDraw₁ s a.coord) → (W z).1 = Pillowcase.mk (straightDraw s a.coord) := by
  -- The homeomorphism moves the points along the lines `x - y = const`.
  let μ : ℝ × ℝ → ℝ := fun x => max 0 (min x.1 (min (x.2 - x.1) (2 - x.1 - x.2)))
  let ν : ℝ × ℝ → ℝ := fun x => max 0 (min (3 * x.1) (min (x.2 - x.1) (3 / 7 * (2 - x.1 - x.2))))
  have c1 : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
  have c2 : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
  have cμ : Continuous μ := continuous_const.max (c1.min ((c2.sub c1).min ((continuous_const.sub c1).sub c2)))
  have cν : Continuous ν := continuous_const.max ((continuous_const.mul c1).min
    ((c2.sub c1).min (continuous_const.mul ((continuous_const.sub c1).sub c2))))
  -- A number is the middle one of three as soon as it is given by its cases.
  have mm : ∀ {a b c m : ℝ}, 0 ≤ m → (m = 0 ∨ (m ≤ a ∧ m ≤ b ∧ m ≤ c)) → (a ≤ m ∨ b ≤ m ∨ c ≤ m) →
      max 0 (min a (min b c)) = m := by
    intro a b c m h0 h1 h2
    refine le_antisymm (max_le h0 ?_) ?_
    · rcases h2 with h | h | h
      · exact (min_le_left _ _).trans h
      · exact ((min_le_right _ _).trans (min_le_left _ _)).trans h
      · exact ((min_le_right _ _).trans (min_le_right _ _)).trans h
    · rcases h1 with h | ⟨ha, hb, hc⟩
      · rw [h]; exact le_max_left _ _
      · exact (le_min ha (le_min hb hc)).trans (le_max_right _ _)
  have sp : ∀ a b c : ℝ, 0 ≤ max 0 (min a (min b c)) ∧ (max 0 (min a (min b c)) = 0 ∨ (max 0 (min a (min b c)) ≤ a ∧
      max 0 (min a (min b c)) ≤ b ∧ max 0 (min a (min b c)) ≤ c)) ∧
      (a ≤ max 0 (min a (min b c)) ∨ b ≤ max 0 (min a (min b c)) ∨ c ≤ max 0 (min a (min b c))) := by
    intro a b c
    refine ⟨le_max_left _ _, ?_, ?_⟩
    · rcases le_total (min a (min b c)) 0 with h | h
      · exact .inl (max_eq_left h)
      · rw [max_eq_right h]
        exact .inr ⟨min_le_left _ _, (min_le_right _ _).trans (min_le_left _ _),
          (min_le_right _ _).trans (min_le_right _ _)⟩
    · have : min a (min b c) ≤ max 0 (min a (min b c)) := le_max_right _ _
      rcases min_choice a (min b c) with h | h
      · exact .inl (h.symm.le.trans this)
      · rcases min_choice b c with h' | h'
        · exact .inr (.inl ((h.trans h').symm.le.trans this))
        · exact .inr (.inr ((h.trans h').symm.le.trans this))
  have h12 : ∀ x : ℝ × ℝ, ν (x.1 - 2 / 3 * μ x, x.2 - 2 / 3 * μ x) = μ x := by
    rintro ⟨x, y⟩
    obtain ⟨h0, h1, h2⟩ := sp x (y - x) (2 - x - y)
    change max 0 (min (3 * (x - 2 / 3 * μ (x, y))) (min (y - 2 / 3 * μ (x, y) - (x - 2 / 3 * μ (x, y)))
      (3 / 7 * (2 - (x - 2 / 3 * μ (x, y)) - (y - 2 / 3 * μ (x, y)))))) = μ (x, y)
    change 0 ≤ μ (x, y) at h0
    change μ (x, y) = 0 ∨ μ (x, y) ≤ x ∧ μ (x, y) ≤ y - x ∧ μ (x, y) ≤ 2 - x - y at h1
    change x ≤ μ (x, y) ∨ y - x ≤ μ (x, y) ∨ 2 - x - y ≤ μ (x, y) at h2
    generalize μ (x, y) = m at h0 h1 h2 ⊢
    refine mm h0 (h1.imp id fun ⟨a, b, c⟩ => ⟨by linarith, by linarith, by linarith⟩) ?_
    rcases h2 with h | h | h
    · exact .inl (by linarith)
    · exact .inr (.inl (by linarith))
    · exact .inr (.inr (by linarith))
  have h21 : ∀ x : ℝ × ℝ, μ (x.1 + 2 / 3 * ν x, x.2 + 2 / 3 * ν x) = ν x := by
    rintro ⟨x, y⟩
    obtain ⟨h0, h1, h2⟩ := sp (3 * x) (y - x) (3 / 7 * (2 - x - y))
    change max 0 (min (x + 2 / 3 * ν (x, y)) (min (y + 2 / 3 * ν (x, y) - (x + 2 / 3 * ν (x, y)))
      (2 - (x + 2 / 3 * ν (x, y)) - (y + 2 / 3 * ν (x, y))))) = ν (x, y)
    change 0 ≤ ν (x, y) at h0
    change ν (x, y) = 0 ∨ ν (x, y) ≤ 3 * x ∧ ν (x, y) ≤ y - x ∧ ν (x, y) ≤ 3 / 7 * (2 - x - y) at h1
    change 3 * x ≤ ν (x, y) ∨ y - x ≤ ν (x, y) ∨ 3 / 7 * (2 - x - y) ≤ ν (x, y) at h2
    generalize ν (x, y) = m at h0 h1 h2 ⊢
    refine mm h0 (h1.imp id fun ⟨a, b, c⟩ => ⟨by linarith, by linarith, by linarith⟩) ?_
    rcases h2 with h | h | h
    · exact .inl (by linarith)
    · exact .inr (.inl (by linarith))
    · exact .inr (.inr (by linarith))
  let h : ℝ × ℝ ≃ ℝ × ℝ := ⟨fun x => (x.1 - 2 / 3 * μ x, x.2 - 2 / 3 * μ x),
    fun x => (x.1 + 2 / 3 * ν x, x.2 + 2 / 3 * ν x),
    fun x => by dsimp only; rw [h12]; exact Prod.ext (by ring) (by ring),
    fun x => by dsimp only; rw [h21]; exact Prod.ext (by ring) (by ring)⟩
  have ch : Continuous h := (c1.sub (continuous_const.mul cμ)).prodMk (c2.sub (continuous_const.mul cμ))
  have ch' : Continuous h.symm := (c1.add (continuous_const.mul cν)).prodMk (c2.add (continuous_const.mul cν))
  let T : Set (ℝ × ℝ) := {x | 0 < x.1 ∧ x.1 < x.2 ∧ x.1 + x.2 < 2}
  have oT : IsOpen T := (isOpen_lt continuous_const c1).inter
    ((isOpen_lt c1 c2).inter (isOpen_lt (c1.add c2) continuous_const))
  have vT : Convex ℝ T := by
    rintro ⟨x, y⟩ ⟨a, d, e⟩ ⟨x', y'⟩ ⟨a', d', e'⟩ s t s0 t0 hs
    dsimp only at a d e a' d' e'
    change 0 < s * x + t * x' ∧ s * x + t * x' < s * y + t * y' ∧ s * x + t * x' + (s * y + t * y') < 2
    obtain rfl : t = 1 - s := by linarith
    refine ⟨?_, ?_, ?_⟩ <;> rcases s0.eq_or_lt with rfl | s1 <;> nlinarith
  have hid : ∀ x, x ∉ T → h x = x := fun x hx => by
    have : μ x = 0 := by
      refine mm le_rfl (.inl rfl) ?_
      by_contra hn
      rw [not_or, not_or, not_le, not_le, not_le] at hn
      exact hx ⟨hn.1, by linarith [hn.2.1], by linarith [hn.2.2]⟩
    change (x.1 - 2 / 3 * μ x, x.2 - 2 / 3 * μ x) = x
    rw [this]; exact Prod.ext (by ring) (by ring)
  obtain ⟨W, cW, cW', iW, hW⟩ := exists_pillow_cell (c := (1 / 2, 1)) (T := T)
    ⟨by norm_num, by norm_num, by norm_num⟩ oT vT (fun x hx => ⟨hx.1, hx.1.trans hx.2.1, hx.2.2⟩) h ch ch' hid
  refine ⟨W, cW, cW', iW, fun s a z e => ?_⟩
  have as : a.coord 0 + a.coord 1 + a.coord 2 = 1 := by rw [← Fin.sum_univ_three]; exact a.sum_eq
  have a0 := a.nonneg 0
  have a1 := a.nonneg 1
  have a2 := a.nonneg 2
  -- The width of a line.
  have hl : lineW a.coord = 1 - |2 * a.coord 0 + a.coord 2 - 1| := by
    unfold lineW; rw [show a.coord 0 - a.coord 1 = 2 * a.coord 0 + a.coord 2 - 1 by linarith]
  have hw : a.coord 2 ≤ lineW a.coord ∧ lineW a.coord ≤ 2 * a.coord 0 + a.coord 2 ∧
      lineW a.coord ≤ 2 - (2 * a.coord 0 + a.coord 2) ∧
      (lineW a.coord = 2 * a.coord 0 + a.coord 2 ∨ lineW a.coord = 2 - (2 * a.coord 0 + a.coord 2)) := by
    rw [hl]
    rcases abs_cases (2 * a.coord 0 + a.coord 2 - 1) with ⟨h, h'⟩ | ⟨h, h'⟩ <;> rw [h]
    · exact ⟨by linarith, by linarith, by linarith, .inr (by ring)⟩
    · exact ⟨by linarith, by linarith, by linarith, .inl (by ring)⟩
  obtain ⟨w1, w2, w3, w4⟩ := hw
  rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
  · change _ = Pillowcase.mk (a.coord 0 + a.coord 1, a.coord 1) at e
    rw [hW _ z (by dsimp only; linarith) a1 (by dsimp only; linarith) e, hid _ fun hx => by
      have := hx.2.1; dsimp only at this; linarith]
    rfl
  · change _ = Pillowcase.mk (2 * a.coord 2 + a.coord 0 + a.coord 1, a.coord 1) at e
    rw [hW _ z (by dsimp only; linarith) a1 (by dsimp only; linarith) e, hid _ fun hx => by
      have := hx.2.1; dsimp only at this; linarith]
    rfl
  · change _ = Pillowcase.mk ((lineW a.coord + a.coord 2) / 2, 2 * a.coord 0 + a.coord 2) at e
    rw [hW _ z (by dsimp only; linarith) (by dsimp only; linarith) (by dsimp only; linarith) e]
    have hμ : μ ((lineW a.coord + a.coord 2) / 2, 2 * a.coord 0 + a.coord 2) = (lineW a.coord - a.coord 2) / 2 := by
      refine mm (by linarith) (.inr ⟨by dsimp only; linarith, by dsimp only; linarith, by dsimp only; linarith⟩) ?_
      rcases w4 with w | w
      · exact .inr (.inl (by dsimp only; linarith))
      · exact .inr (.inr (by dsimp only; linarith))
    have hp : partner (2 * a.coord 0 + 3 * a.coord 2) (a.coord 2) = (lineW a.coord + 5 * a.coord 2) / 6 := by
      unfold partner
      rw [max_eq_left a2, min_eq_right a2, hl,
        show 2 * a.coord 0 + 3 * a.coord 2 - 2 * a.coord 2 - 1 = 2 * a.coord 0 + a.coord 2 - 1 by ring, add_zero]
    refine congrArg _ ?_
    change (_ - 2 / 3 * μ _, _ - 2 / 3 * μ _) = (partner _ _, _ - 2 * partner _ _)
    rw [hμ, hp]
    exact Prod.ext (by ring) (by dsimp only; ring)
  · change _ = Pillowcase.mk ((lineW a.coord - a.coord 2) / 2, 2 * a.coord 0 + a.coord 2) at e
    rw [hW _ z (by dsimp only; linarith) (by dsimp only; linarith) (by dsimp only; linarith) e]
    have hμ : μ ((lineW a.coord - a.coord 2) / 2, 2 * a.coord 0 + a.coord 2) = (lineW a.coord - a.coord 2) / 2 :=
      mm (by linarith) (.inr ⟨le_rfl, by dsimp only; linarith, by dsimp only; linarith⟩) (.inl le_rfl)
    have hp : partner (2 * a.coord 0 + a.coord 2) (-a.coord 2) = (lineW a.coord - a.coord 2) / 6 := by
      unfold partner
      rw [max_eq_right (by linarith), min_eq_left (by linarith), hl]
      ring_nf
    refine congrArg _ ?_
    change (_ - 2 / 3 * μ _, _ - 2 / 3 * μ _) = (partner _ _, _ - 2 * partner _ _)
    rw [hμ, hp]
    exact Prod.ext (by ring) (by dsimp only; ring)

end QOU.Core.SimplexGluing

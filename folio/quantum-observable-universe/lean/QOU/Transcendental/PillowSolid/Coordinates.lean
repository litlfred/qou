import QOU.Core.PillowSquares
import QOU.Core.SlopeRelation
import QOU.Transcendental.SimplexGluing.HalfTwists

/-!
# The pillowcase as the boundary of a flat pillow in space

The pillowcase is two squares glued along their boundary. `pillowCoord` puts it into space as the graph of `± min (1 - |p|) (1 - |r|)` over the square
`|p|, |r| ≤ 1`. The four corners go to the corners of the square.

* `pillowCoord_props`: `pillowCoord` is continuous and injective, it has this image, the curves of the slopes `(0, 1)` and `(1, 0)` are the level curves
  of `r` and `p`, and `pillowSwap` exchanges `p` and `r`. On the square `0 ≤ x, y ≤ 1` it is `(1 - 2 x, 1 - 2 y, min (1 - |1 - 2 x|) (1 - |1 - 2 y|))`.

Archimedean step: T3 `pillowCoord_props`
-/

set_option autoImplicit false

open Set Topology Real

namespace QOU.Core.SimplexGluing

/-- The even triangle wave of period `2`: it is `1 - 2 |x|` for `|x| ≤ 1`. -/
noncomputable def evenWave (x : ℝ) : ℝ := 1 - 2 * (arccos (cos (π * x)) / π)

/-- The odd triangle wave of period `2`: it is `1 - |1 - 2 x|` for `0 ≤ x ≤ 1`. -/
noncomputable def oddWave (x : ℝ) : ℝ := 2 * (arcsin (sin (π * x)) / π)

/-- The smaller absolute value, with the sign of the product. -/
noncomputable def signedMin (u v : ℝ) : ℝ := (|u + v| - |u - v|) / 2

/-- **The pillowcase in space.** -/
noncomputable def pillowCoord : Pillowcase ℝ → ℝ × ℝ × ℝ :=
  Quot.lift (fun x : ℝ × ℝ => (evenWave x.1, evenWave x.2, signedMin (oddWave x.1) (oddWave x.2))) (by
    have e1 : ∀ (a : ℝ) (m : ℤ), evenWave (a + 2 * m) = evenWave a := fun a m => by
      unfold evenWave; rw [show π * (a + 2 * m) = π * a + m * (2 * π) by ring, cos_add_int_mul_two_pi]
    have e2 : ∀ a : ℝ, evenWave (-a) = evenWave a := fun a => by
      unfold evenWave; rw [mul_neg, cos_neg]
    have o1 : ∀ (a : ℝ) (m : ℤ), oddWave (a + 2 * m) = oddWave a := fun a m => by
      unfold oddWave; rw [show π * (a + 2 * m) = π * a + m * (2 * π) by ring, sin_add_int_mul_two_pi]
    have o2 : ∀ a : ℝ, oddWave (-a) = -oddWave a := fun a => by
      unfold oddWave; rw [mul_neg, sin_neg, arcsin_neg]; ring
    rintro x y ⟨m, n, ⟨h, h'⟩ | ⟨h, h'⟩⟩ <;> dsimp only <;> rw [h, h']
    · rw [e1, e1, o1, o1]
    · rw [e1, e1, o1, o1, e2, e2, o2, o2]
      unfold signedMin
      rw [show -oddWave x.1 + -oddWave x.2 = -(oddWave x.1 + oddWave x.2) by ring,
        show -oddWave x.1 - -oddWave x.2 = -(oddWave x.1 - oddWave x.2) by ring, abs_neg, abs_neg])

/-- **The coordinates of the pillowcase.** -/
theorem pillowCoord_props : Continuous pillowCoord ∧ Function.Injective pillowCoord ∧
    (∀ z, |(pillowCoord z).1| ≤ 1 ∧ |(pillowCoord z).2.1| ≤ 1 ∧
      |(pillowCoord z).2.2| = min (1 - |(pillowCoord z).1|) (1 - |(pillowCoord z).2.1|)) ∧
    (∀ p r m : ℝ, |p| ≤ 1 → |r| ≤ 1 → |m| = min (1 - |p|) (1 - |r|) → ∃ z, pillowCoord z = (p, r, m)) ∧
    (∀ z z', Pillowcase.slopeSetoid ℝ 0 1 z z' ↔ (pillowCoord z).2.1 = (pillowCoord z').2.1) ∧
    (∀ z z', Pillowcase.slopeSetoid ℝ 1 0 z z' ↔ (pillowCoord z).1 = (pillowCoord z').1) ∧
    (∀ z, pillowCoord (pillowSwap z) = ((pillowCoord z).2.1, (pillowCoord z).1, (pillowCoord z).2.2)) ∧
    ∀ x y : ℝ, |x| ≤ 1 → 0 ≤ y → y ≤ 1 → pillowCoord (Pillowcase.mk (x, y)) =
      (1 - 2 * |x|, 1 - 2 * y, if 0 ≤ x then min (1 - |1 - 2 * abs x|) (1 - |1 - 2 * y|)
        else -min (1 - |1 - 2 * abs x|) (1 - |1 - 2 * y|)) := by
  have hpi := pi_pos
  have ew : ∀ x : ℝ, |x| ≤ 1 → evenWave x = 1 - 2 * |x| := fun x hx => by
    have : cos (π * x) = cos (π * |x|) := by
      rcases abs_choice x with h | h <;> rw [h]
      rw [mul_neg, cos_neg]
    unfold evenWave
    rw [this, arccos_cos (by positivity) (by nlinarith), mul_div_cancel_left₀ _ hpi.ne']
  have ow : ∀ x : ℝ, 0 ≤ x → x ≤ 1 → oddWave x = 1 - |1 - 2 * x| := fun x h0 h1 => by
    unfold oddWave
    rcases le_total x (1 / 2) with h | h
    · rw [arcsin_sin (by nlinarith) (by nlinarith), mul_div_cancel_left₀ _ hpi.ne', abs_of_nonneg (by linarith)]; ring
    · rw [show sin (π * x) = sin (π * (1 - x)) by rw [mul_sub, mul_one, sin_pi_sub],
        arcsin_sin (by nlinarith) (by nlinarith), mul_div_cancel_left₀ _ hpi.ne', abs_of_nonpos (by linarith)]; ring
  have on : ∀ a : ℝ, oddWave (-a) = -oddWave a := fun a => by
    unfold oddWave; rw [mul_neg, sin_neg, arcsin_neg]; ring
  have sm : ∀ {u v : ℝ}, 0 ≤ u → 0 ≤ v → signedMin u v = min u v := fun {u v} hu hv => by
    unfold signedMin
    rw [abs_of_nonneg (add_nonneg hu hv)]
    rcases le_total u v with h | h
    · rw [min_eq_left h, abs_of_nonpos (by linarith)]; ring
    · rw [min_eq_right h, abs_of_nonneg (by linarith)]; ring
  have sn : ∀ u v : ℝ, signedMin (-u) v = -signedMin u v := fun u v => by
    unfold signedMin
    rw [show -u + v = -(u - v) by ring, show -u - v = -(u + v) by ring, abs_neg, abs_neg]; ring
  have val : ∀ x y : ℝ, |x| ≤ 1 → 0 ≤ y → y ≤ 1 → pillowCoord (Pillowcase.mk (x, y)) =
      (1 - 2 * |x|, 1 - 2 * y, if 0 ≤ x then min (1 - |1 - 2 * abs x|) (1 - |1 - 2 * y|)
        else -min (1 - |1 - 2 * abs x|) (1 - |1 - 2 * y|)) := fun x y hx y0 y1 => by
    have nn : ∀ {a : ℝ}, 0 ≤ a → a ≤ 1 → 0 ≤ 1 - |1 - 2 * a| := fun {a} h0 h1 =>
      sub_nonneg.2 (abs_le.2 ⟨by linarith, by linarith⟩)
    change (evenWave x, evenWave y, signedMin (oddWave x) (oddWave y)) = _
    rw [ew x hx, ew y (by rwa [abs_of_nonneg y0]), abs_of_nonneg y0, ow y y0 y1]
    split_ifs with h
    · rw [abs_of_nonneg h] at hx ⊢
      rw [ow x h hx, sm (nn h hx) (nn y0 y1)]
    · have h' : |x| = -x := abs_of_neg (not_le.1 h)
      rw [h'] at hx ⊢
      have h0 : 0 ≤ -x := by linarith [not_le.1 h]
      have := on (-x)
      rw [neg_neg] at this
      rw [this, sn, ow (-x) h0 hx, sm (nn h0 hx) (nn y0 y1)]
  -- representatives
  have rep : ∀ z : Pillowcase ℝ, ∃ x y : ℝ, |x| ≤ 1 ∧ 0 ≤ y ∧ y ≤ 1 ∧ z = Pillowcase.mk (x, y) := by
    rintro ⟨u⟩
    obtain ⟨v, h, h1, h2, h3, h4⟩ := PillowRel.exists_mem_squares u
    rcases le_total v.1 1 with h5 | h5
    · exact ⟨v.1, v.2, abs_le.2 ⟨by linarith, h5⟩, h3, h4, Pillowcase.mk_eq_iff.2 h⟩
    · refine ⟨v.1 - 2, v.2, abs_le.2 ⟨by linarith, by linarith⟩, h3, h4, Pillowcase.mk_eq_iff.2 (h.trans ⟨-1, 0, .inl ⟨?_, ?_⟩⟩)⟩ <;>
        push_cast <;> ring
  have cE : Continuous evenWave := continuous_const.sub (continuous_const.mul
    ((continuous_arccos.comp (continuous_cos.comp (continuous_const.mul continuous_id))).div_const _))
  have cO : Continuous oddWave := continuous_const.mul
    ((continuous_arcsin.comp (continuous_sin.comp (continuous_const.mul continuous_id))).div_const _)
  -- the mirror image in the first coordinate
  have flip : ∀ x y : ℝ, (y = 0 ∨ y = 1 ∨ x = 0 ∨ |x| = 1) → Pillowcase.mk (-x, y) = Pillowcase.mk (x, y) := by
    rintro x y (rfl | rfl | rfl | h)
    · exact Pillowcase.mk_eq_iff.2 ⟨0, 0, .inr ⟨by simp, by simp⟩⟩
    · exact Pillowcase.mk_eq_iff.2 ⟨0, 1, .inr ⟨by simp, by norm_num⟩⟩
    · rw [neg_zero]
    · rcases eq_or_eq_neg_of_abs_eq h with rfl | rfl
      · exact Pillowcase.mk_eq_iff.2 ⟨1, 0, .inl ⟨by norm_num, by simp⟩⟩
      · exact Pillowcase.mk_eq_iff.2 ⟨-1, 0, .inl ⟨by norm_num, by simp⟩⟩
  have small : ∀ {a : ℝ}, 0 ≤ a → a ≤ 1 → |1 - 2 * a| ≤ 1 := fun h0 h1 => abs_le.2 ⟨by linarith, by linarith⟩
  have one : ∀ {a : ℝ}, |1 - 2 * a| = 1 → a = 0 ∨ a = 1 := fun {a} h => by
    rcases eq_or_eq_neg_of_abs_eq h with h | h
    · left; linarith
    · right; linarith
  have zero : ∀ {x y : ℝ}, |x| ≤ 1 → 0 ≤ y → y ≤ 1 → min (1 - |1 - 2 * abs x|) (1 - |1 - 2 * y|) = 0 → y = 0 ∨ y = 1 ∨ x = 0 ∨ |x| = 1 := by
    intro x y hx y0 y1 h
    rcases min_choice (1 - |1 - 2 * abs x|) (1 - |1 - 2 * y|) with h' | h' <;> rw [h'] at h
    · rcases one (show |1 - 2 * abs x| = 1 by linarith) with h | h
      · exact .inr (.inr (.inl (abs_eq_zero.1 h)))
      · exact .inr (.inr (.inr h))
    · rcases one (show |1 - 2 * y| = 1 by linarith) with h | h
      · exact .inl h
      · exact .inr (.inl h)
  have pos : ∀ {x y : ℝ}, |x| ≤ 1 → 0 ≤ y → y ≤ 1 → 0 ≤ min (1 - |1 - 2 * abs x|) (1 - |1 - 2 * y|) := fun hx y0 y1 =>
    le_min (sub_nonneg.2 (small (abs_nonneg _) hx)) (sub_nonneg.2 (small y0 y1))
  have swap : ∀ z, pillowCoord (pillowSwap z) = ((pillowCoord z).2.1, (pillowCoord z).1, (pillowCoord z).2.2) := by
    rintro ⟨x⟩
    refine Prod.ext rfl (Prod.ext rfl ?_)
    change signedMin (oddWave x.2) (oddWave x.1) = signedMin (oddWave x.1) (oddWave x.2)
    unfold signedMin
    rw [add_comm, abs_sub_comm]
  have ss : ∀ z, pillowSwap (pillowSwap z) = z := by rintro ⟨x⟩; rfl
  have s01 : ∀ z z', Pillowcase.slopeSetoid ℝ 0 1 z z' ↔ (pillowCoord z).2.1 = (pillowCoord z').2.1 := by
    intro z z'
    constructor
    · rintro ⟨x, x', rfl, rfl, h⟩
      have : x.2 = x'.2 := by simpa using h
      change evenWave x.2 = evenWave x'.2
      rw [this]
    · intro h
      obtain ⟨x, y, hx, y0, y1, rfl⟩ := rep z
      obtain ⟨x', y', hx', y0', y1', rfl⟩ := rep z'
      rw [val x y hx y0 y1, val x' y' hx' y0' y1'] at h
      dsimp only at h
      exact ⟨(x, y), (x', y'), rfl, rfl, by dsimp only; rw [show y = y' by linarith]; push_cast; ring⟩
  refine ⟨?_, ?_, ?_, ?_, s01, ?_, swap, val⟩
  · refine continuous_quot_lift _ ((cE.comp continuous_fst).prodMk ((cE.comp continuous_snd).prodMk ?_))
    unfold signedMin
    exact ((((cO.comp continuous_fst).add (cO.comp continuous_snd)).abs).sub
      (((cO.comp continuous_fst).sub (cO.comp continuous_snd)).abs)).div_const _
  · intro z z' h
    obtain ⟨x, y, hx, y0, y1, rfl⟩ := rep z
    obtain ⟨x', y', hx', y0', y1', rfl⟩ := rep z'
    rw [val x y hx y0 y1, val x' y' hx' y0' y1', Prod.mk.injEq, Prod.mk.injEq] at h
    obtain ⟨h1, h2, h3⟩ := h
    obtain rfl : y = y' := by linarith
    have h1 : |x| = |x'| := by linarith
    rcases abs_eq_abs.1 h1 with rfl | rfl
    · rfl
    · refine flip _ _ (zero hx' y0 y1 ?_)
      have := pos hx' y0 y1
      rw [abs_neg] at h3
      rcases lt_trichotomy x' 0 with h | rfl | h
      · rw [if_pos (by linarith), if_neg (by linarith)] at h3; linarith
      · simp only [abs_zero, mul_zero, sub_zero, abs_one, sub_self]
        exact min_eq_left (sub_nonneg.2 (small y0 y1))
      · rw [if_neg (by linarith), if_pos h.le] at h3; linarith
  · intro z
    obtain ⟨x, y, hx, y0, y1, rfl⟩ := rep z
    rw [val x y hx y0 y1]
    refine ⟨small (abs_nonneg _) hx, small y0 y1, ?_⟩
    dsimp only
    split_ifs
    · exact abs_of_nonneg (pos hx y0 y1)
    · rw [abs_neg]; exact abs_of_nonneg (pos hx y0 y1)
  · intro p r m hp hr hm
    obtain ⟨p0, p1⟩ := abs_le.1 hp
    obtain ⟨r0, r1⟩ := abs_le.1 hr
    have a0 : 0 ≤ (1 - p) / 2 := by linarith
    have a1 : (1 - p) / 2 ≤ 1 := by linarith
    have ep : 1 - 2 * ((1 - p) / 2) = p := by ring
    have er : 1 - 2 * ((1 - r) / 2) = r := by ring
    rcases le_total 0 m with h | h
    · refine ⟨Pillowcase.mk ((1 - p) / 2, (1 - r) / 2), ?_⟩
      rw [val _ _ (by rwa [abs_of_nonneg a0]) (by linarith) (by linarith), if_pos a0, abs_of_nonneg a0, ep, er, ← hm, abs_of_nonneg h]
    · refine ⟨Pillowcase.mk (-((1 - p) / 2), (1 - r) / 2), ?_⟩
      rw [val _ _ (by rwa [abs_neg, abs_of_nonneg a0]) (by linarith) (by linarith), abs_neg, abs_of_nonneg a0, ep, er, ← hm, abs_of_nonpos h]
      split_ifs with h'
      · have : p = 1 := by linarith
        subst this
        have : |m| ≤ 0 := by rw [hm]; exact (min_le_left _ _).trans (by simp)
        have := abs_nonpos_iff.1 this
        subst this; simp
      · rw [neg_neg]
  · intro z z'
    have : Pillowcase.slopeSetoid ℝ 1 0 z z' ↔ Pillowcase.slopeSetoid ℝ 0 1 (pillowSwap z) (pillowSwap z') := by
      constructor
      · rintro ⟨x, x', rfl, rfl, h⟩
        exact ⟨x.swap, x'.swap, rfl, rfl, by simpa using h⟩
      · rintro ⟨x, x', h, h', e⟩
        exact ⟨x.swap, x'.swap, by rw [← ss z, h]; rfl, by rw [← ss z', h']; rfl, by simpa using e⟩
    rw [this, s01, swap, swap]

end QOU.Core.SimplexGluing

import QOU.Transcendental.BorromeanComplement.OctantContinuous
import QOU.Transcendental.BorromeanComplement.SideArc

/-!
# The eight cubes cover the 3-sphere

The maps `toSphere ε` of the cube are continuous, and their images cover the 3-sphere. The sum `r` of the absolute values of a point `x` of space is the
radius of a level between `0` and `3`. The corners of the cube are connected by points whose sides are proportional to the `|x i|` (`exists_sideArc`), so
this level occurs among them, and there the image is `x`.

Archimedean step: T3 `toSphere_surjective`
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open Topology

/-- **The eight cubes cover the 3-sphere**, by a continuous map. -/
theorem toSphere_surjective : Continuous (fun a : (Fin 3 → Bool) × Cube => toSphere a.1 a.2) ∧ ∀ y, ∃ ε p, toSphere ε p = y := by
  refine ⟨continuous_prod_of_discrete_left.2 fun ε => (continuous_toSphere ε).1, fun y => ?_⟩
  induction y using OnePoint.rec with
  | infty =>
    have h1 : InCube (1 : Fin 3 → ℝ) := fun _ => ⟨zero_le_one, le_rfl⟩
    exact ⟨fun _ => false, ⟨1, h1⟩, if_pos (by simp [height]; norm_num)⟩
  | coe x =>
    -- a point of the cube whose image is `x`
    suffices h : ∃ (ε : Fin 3 → Bool) (p : Fin 3 → ℝ), InCube p ∧ IsOctant ε p x by
      obtain ⟨ε, p, hp, hx⟩ := h
      refine ⟨ε, ⟨p, hp⟩, ?_⟩
      rcases (continuous_toSphere ε).2 ⟨p, hp⟩ with ⟨h, -⟩ | ⟨x', h, h'⟩
      · exact absurd h hx.height_ne
      · rw [h, h'.unique hx hp fun _ _ => rfl]
    set r := |x 0| + |x 1| + |x 2| with hr
    have hr0 : 0 ≤ r := add_nonneg (add_nonneg (abs_nonneg _) (abs_nonneg _)) (abs_nonneg _)
    obtain ⟨t, t0, t3, ht⟩ : ∃ t, 0 ≤ t ∧ t < 3 ∧ IsRadius t r := by
      by_cases h1 : r ≤ 1 / 2
      · exact ⟨2 * r, by linarith, by linarith, .inl ⟨by linarith, rfl⟩⟩
      · have h1 := not_le.1 h1
        have hr0 : 0 < r := lt_trans (by norm_num) h1
        by_cases h2 : r ≤ 2
        · have b : 1 ≤ 2 / r := (one_le_div hr0).2 h2
          have c : 2 / r < 4 := (div_lt_iff₀ hr0).2 (by linarith)
          exact ⟨(7 - 2 / r) / 3, by linarith, by linarith, .inr (.inl ⟨⟨by linarith, by linarith⟩, by
            rw [mul_div_cancel₀ _ three_ne_zero, sub_sub_cancel, div_mul_cancel₀ _ hr0.ne']⟩)⟩
        · have b : 2 / r < 1 := (div_lt_one hr0).2 (not_le.1 h2)
          have a : 0 < 2 / r := div_pos two_pos hr0
          exact ⟨3 - 2 / r, by linarith, by linarith, .inr (.inr ⟨by linarith, by rw [sub_sub_cancel, div_mul_cancel₀ _ hr0.ne']⟩)⟩
    let ε : Fin 3 → Bool := fun i => if 0 ≤ x i then false else true
    have hε : ∀ i, x i = sgn (ε i) * |x i| := by
      intro i
      by_cases h : 0 ≤ x i
      · simp only [ε, if_pos h, abs_of_nonneg h]; simp [sgn]
      · simp only [ε, if_neg h, abs_of_neg (not_le.1 h)]; simp [sgn]
    rcases hr0.eq_or_lt with h0 | h0
    · have a0 := abs_nonneg (x 0); have a1 := abs_nonneg (x 1); have a2 := abs_nonneg (x 2)
      have hx0 : x = 0 := by
        funext i
        refine abs_eq_zero.1 ?_
        fin_cases i
        · show |x 0| = 0; linarith
        · show |x 1| = 0; linarith
        · show |x 2| = 0; linarith
      refine ⟨ε, 0, fun _ => ⟨le_rfl, zero_le_one⟩, 0, 0, le_rfl, ?_, zero_mul _, fun i => by rw [hx0]; simp⟩
      rw [show height (0 : Fin 3 → ℝ) = 0 by simp [height]]
      exact isRadius_zero
    · obtain ⟨C, hC, c0, c1, hCd⟩ := exists_sideArc (d := fun i => |x i| / r) (fun i => div_nonneg (abs_nonneg _) h0.le)
        (by rw [← add_div, ← add_div, ← hr, div_self h0.ne'])
      have hh : Continuous (height : (Fin 3 → ℝ) → ℝ) := ((continuous_apply 0).add (continuous_apply 1)).add (continuous_apply 2)
      obtain ⟨p, hpC, hpt⟩ := hC.intermediate_value c0 c1 hh.continuousOn
        (show t ∈ Set.Icc (height 0) (height 1) from ⟨by simpa [height] using t0, by simp [height]; linarith⟩)
      obtain ⟨hp, k, hk, hs⟩ := hCd p hpC
      have hne : height p ≠ 0 := by
        intro e
        rw [← hpt, e] at ht
        exact h0.ne (isRadius_zero.eq ht)
      have hk' : sides p = k := by
        rw [sides, hs, hs, hs, ← mul_add, ← mul_add, ← add_div, ← add_div, ← hr, div_self h0.ne', mul_one]
      have hk0 : 0 < k := hk' ▸ sides_pos hp hne (hpt ▸ t3.ne)
      refine ⟨ε, p, hp, r / k, r, div_nonneg hr0 hk0.le, hpt ▸ ht, by rw [hk', div_mul_cancel₀ _ hk0.ne'], fun i => ?_⟩
      rw [hs, show r / k * (k * (|x i| / r)) = |x i| by rw [← mul_assoc, div_mul_cancel₀ _ hk0.ne', mul_div_cancel₀ _ h0.ne'], ← hε]

end QOU.Core.BorromeanComplement

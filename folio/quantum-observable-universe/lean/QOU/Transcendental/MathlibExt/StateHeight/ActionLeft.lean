import QOU.Transcendental.MathlibExt.StateHeight.ActionHorizontal
import QOU.Transcendental.MathlibExt.StateHeight.ReActionNegOne
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The action to the left of the critical point

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 action_left
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Set Filter Topology in
/-- **To the left of the critical point the action for `m = −1` is below the value `−Re action(z₀)`** of the action for
`m = 0` at the reflected critical point, on the same horizontal line. -/
theorem action_left {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0) (h3 : 0 < z₀.im) (h4 : z₀.im ≤ 1 / 6)
    (crit : actionDer 1 2 0 z₀ = 0) {x : ℝ} (x1 : -1 < x) (x2 : x ≤ z₀.re) :
    (action 1 2 (-1) (x + z₀.im * I)).re ≤ -(action 1 2 0 z₀).re := by
  have pi := Real.pi_pos
  obtain ⟨d, odd, left, right⟩ := action_horizontal h1 h2 crit
  obtain ⟨F, hF⟩ : ∃ F : ℝ → ℝ, F = fun x : ℝ => (action 1 2 0 (x + z₀.im * I)).re := ⟨_, rfl⟩
  rw [← hF] at d left
  have odd' : ∀ x : ℝ, |x| < 1 → F (-x) = -F x := fun x hx => by have := odd x hx; rwa [hF]
  have e : (action 1 2 (-1) (x + z₀.im * I)).re = F x + Real.pi * z₀.im := by
    rw [hF, re_action_neg_one]; simp
  -- the value of `F` at `-1` is at most `-π c/2`
  have low : F x ≤ -(Real.pi * z₀.im / 2) := by
    have b : ∀ᶠ y in 𝓝[>] (-1 : ℝ), F x ≤ Real.pi * z₀.im * y / 2 := by
      filter_upwards [Ioo_mem_nhdsGT x1] with y hy
      refine (left ⟨hy.1, by linarith [hy.2]⟩ ⟨x1, x2⟩ hy.2.le).trans ?_
      have r := re_height_le (z := y + z₀.im * I) (by simpa using hy.1) (by simp; linarith [hy.2])
      have re : (y + z₀.im * I : ℂ).re = y := by simp
      have im : (y + z₀.im * I : ℂ).im = z₀.im := by simp
      rw [re, im, abs_of_pos h3] at r
      simp only [hF, action]
      rw [show ((1 : ℕ) + (2 : ℕ) : ℂ) / 2 * height (y + z₀.im * I) - Real.pi * I * ((1 : ℕ) - (2 : ℕ)) / 8 * (y + z₀.im * I) ^ 2 +
        Real.pi * I * (0 : ℝ) * (y + z₀.im * I) = ((3 / 2 : ℝ) : ℂ) * height (y + z₀.im * I) +
          ((-(Real.pi * y * z₀.im / 4) : ℝ) : ℂ) + ((Real.pi * (y ^ 2 - z₀.im ^ 2) / 8 : ℝ) : ℂ) * I by
            push_cast; linear_combination (Real.pi * I * z₀.im ^ 2 / 8 + Real.pi * y * z₀.im / 4 : ℂ) * I_sq,
        add_re, add_re, re_ofReal_mul, re_ofReal_mul, ofReal_re, I_re]
      linarith
    have t : Tendsto (fun y : ℝ => Real.pi * z₀.im * y / 2) (𝓝[>] (-1)) (𝓝 (Real.pi * z₀.im * (-1) / 2)) :=
      (Continuous.tendsto (by fun_prop) (-1 : ℝ)).mono_left nhdsWithin_le_nhds
    refine (ge_of_tendsto t b).trans (le_of_eq (by ring))
  -- the value at `1/2` is at least `π c/2`
  have F0 : F 0 = 0 := by have := odd' 0 (by simp); rw [neg_zero] at this; linarith
  have l2 := Real.log_two_gt_d9
  have cos1 : ∀ t : ℝ, 0 ≤ t → t ≤ 1 / 2 → 1 - 2 * t ≤ Real.cos (Real.pi * t) := fun t t0 t1 => by
    have := Real.one_sub_mul_le_cos (x := Real.pi * t) (by positivity) (by nlinarith)
    refine le_trans (le_of_eq ?_) this
    field_simp
  have step : ∀ s u C L : ℝ, 0 ≤ s → s ≤ u → u ≤ 1 / 2 → 0 < C → C ≤ 4 - 4 * u → L ≤ Real.log C →
      (3 / 4 * L - Real.pi * z₀.im / 4) * (u - s) ≤ F u - F s := fun s u C L s0 su u1 C0 C1 hL => by
    have m : ∀ t ∈ Icc s u, |t| < 1 := fun t ht => abs_lt.2 ⟨by linarith [ht.1], by linarith [ht.2]⟩
    refine (convex_Icc s u).mul_sub_le_image_sub_of_le_deriv (fun t ht => (d t (m t ht)).continuousAt.continuousWithinAt)
      (fun t ht => (d t (m t (interior_subset ht))).differentiableAt.differentiableWithinAt) (fun t ht => ?_) s ⟨le_rfl, su⟩ u
        ⟨su, le_rfl⟩ su
    have ht' := interior_subset ht
    rw [(d t (m t ht')).deriv]
    have a := cos1 t (by linarith [ht'.1]) (by linarith [ht'.2])
    have b := Real.one_le_cosh (Real.pi * z₀.im)
    have := Real.log_le_log C0 (show C ≤ 2 * (Real.cos (Real.pi * t) + Real.cosh (Real.pi * z₀.im)) by linarith [ht'.2])
    linarith
  have s1 := step 0 (1 / 4) 3 (11 / 7 * Real.log 2) le_rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by
    have : Real.log (2 ^ 11) ≤ Real.log (3 ^ 7) := Real.log_le_log (by norm_num) (by norm_num)
    rw [Real.log_pow, Real.log_pow] at this; push_cast at this; linarith)
  have s2 := step (1 / 4) (1 / 2) 2 (Real.log 2) (by norm_num) (by norm_num) le_rfl (by norm_num) (by norm_num) le_rfl
  have p : Real.pi * z₀.im ≤ 3.15 / 6 := by nlinarith [Real.pi_lt_d2]
  have half : F (1 / 2) ≤ -(action 1 2 0 z₀).re := by
    rw [hF]; exact right (1 / 2) (by linarith) (by norm_num)
  rw [e]
  norm_num at s1 s2
  linarith

end Complex.StateHeight

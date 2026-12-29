import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import QOU.Transcendental.MathlibExt.StateHeight.ReHeightDer
import QOU.Transcendental.MathlibExt.StateHeight.HeightSymm
import QOU.Transcendental.MathlibExt.StateHeight.ReHeightLe

/-!
# The action on the horizontal line through the critical point

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 action_horizontal
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Set in
/-- **On the horizontal line through a critical point `z₀` with `−1 < Re z₀ < 0`** the real part of the action is
antitone to the left of `z₀` and at most its value at the reflected critical point `−z̄₀` to the right of `z₀`. That value is
`−Re action(z₀)`, and it is at least `Re action` at `1/2 + i Im z₀`. -/
theorem action_horizontal {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0) (crit : actionDer 1 2 0 z₀ = 0) :
    (∀ x : ℝ, |x| < 1 → HasDerivAt (fun x : ℝ => (action 1 2 0 (x + z₀.im * I)).re)
      (3 / 4 * Real.log (2 * (Real.cos (Real.pi * x) + Real.cosh (Real.pi * z₀.im))) - Real.pi * z₀.im / 4) x) ∧
    (∀ x : ℝ, |x| < 1 → (action 1 2 0 ((-x : ℝ) + z₀.im * I)).re = -(action 1 2 0 (x + z₀.im * I)).re) ∧
    AntitoneOn (fun x : ℝ => (action 1 2 0 (x + z₀.im * I)).re) (Ioc (-1) z₀.re) ∧
    ∀ x : ℝ, z₀.re ≤ x → x < 1 → (action 1 2 0 (x + z₀.im * I)).re ≤ -(action 1 2 0 z₀).re := by
  have pi := Real.pi_pos
  obtain ⟨c, hc⟩ : ∃ c, c = z₀.im := ⟨_, rfl⟩
  obtain ⟨F, hF⟩ : ∃ F : ℝ → ℝ, F = fun x : ℝ => (action 1 2 0 (x + z₀.im * I)).re := ⟨_, rfl⟩
  obtain ⟨F', hF'⟩ : ∃ F' : ℝ → ℝ, F' = fun x : ℝ =>
    3 / 4 * Real.log (2 * (Real.cos (Real.pi * x) + Real.cosh (Real.pi * z₀.im))) - Real.pi * z₀.im / 4 := ⟨_, rfl⟩
  have re : ∀ x : ℝ, (x + z₀.im * I : ℂ).re = x := fun x => by simp
  have aD : ∀ x : ℝ, (actionDer 1 2 0 (x + z₀.im * I)).re = F' x := fun x => by
    rw [actionDer, show ((1 : ℕ) + (2 : ℕ) : ℂ) / 2 * heightDer (x + z₀.im * I) - Real.pi * I * ((1 : ℕ) - (2 : ℕ)) / 4 *
      (x + z₀.im * I) + Real.pi * I * (0 : ℝ) = ((3 / 2 : ℝ) : ℂ) * heightDer (x + z₀.im * I) +
        ((-(Real.pi * z₀.im / 4) : ℝ) : ℂ) + ((Real.pi * x / 4 : ℝ) : ℂ) * I by
          push_cast; linear_combination (Real.pi * z₀.im / 4 : ℂ) * I_sq,
      add_re, add_re, re_ofReal_mul, re_ofReal_mul, ofReal_re, re_heightDer, I_re, hF']
    ring
  have d : ∀ x : ℝ, |x| < 1 → HasDerivAt F (F' x) x := fun x hx => by
    have l : HasDerivAt (fun x : ℂ => x + z₀.im * I) 1 (x : ℂ) := (hasDerivAt_id _).add_const _
    have a : HasDerivAt (action 1 2 0) (actionDer 1 2 0 (x + z₀.im * I)) (x + z₀.im * I) := by
      refine ((((hasDerivAt_height (by rwa [re])).2.1.const_mul _).sub ((hasDerivAt_pow 2 _).const_mul _)).add
        ((hasDerivAt_id _).const_mul _)).congr_deriv ?_
      rw [actionDer]; push_cast; ring
    have := (HasDerivAt.comp (h₂ := action 1 2 0) (h := fun x : ℂ => x + z₀.im * I) (x : ℂ) a l).real_of_complex
    rw [mul_one, aD] at this
    rw [hF]; exact this
  have odd : ∀ x : ℝ, |x| < 1 → F (-x) = -F x := fun x hx => by
    have r : |(x + z₀.im * I : ℂ).re| < 1 := by rwa [re]
    have e : ((-x : ℝ) + z₀.im * I : ℂ) = -(starRingEnd ℂ) (x + z₀.im * I) := by
      rw [map_add, map_mul, conj_ofReal, conj_ofReal, conj_I]; push_cast; ring
    have s := height_symm (z := (starRingEnd ℂ) (x + z₀.im * I)) (by rwa [conj_re])
    have a : action 1 2 0 ((-x : ℝ) + z₀.im * I) = -(starRingEnd ℂ) (action 1 2 0 (x + z₀.im * I)) := by
      rw [e, action, action, s.1, (height_symm r).2]
      simp only [map_add, map_sub, map_mul, map_div₀, map_pow, conj_ofReal, conj_I, map_natCast, map_ofNat, ofReal_zero, map_zero]
      ring
    simp only [hF]
    rw [a, neg_re, conj_re]
  have x0 : |z₀.re| < 1 := abs_lt.2 ⟨h1, by linarith⟩
  have ez : (z₀.re + z₀.im * I : ℂ) = z₀ := re_add_im z₀
  have z' : F' z₀.re = 0 := by rw [← aD, ez, crit, zero_re]
  have even : ∀ x, F' (-x) = F' x := fun x => by simp only [hF', mul_neg, Real.cos_neg]
  have anti : ∀ x y : ℝ, 0 ≤ x → x ≤ y → y < 1 → F' y ≤ F' x := fun x y h h' h'' => by
    have c1 : Real.cos (Real.pi * y) ≤ Real.cos (Real.pi * x) :=
      Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (by nlinarith) (by gcongr)
    have c2 : -1 < Real.cos (Real.pi * y) := by
      rw [← Real.cos_pi]
      exact Real.cos_lt_cos_of_nonneg_of_le_pi (by nlinarith) le_rfl (by nlinarith)
    have c3 := Real.one_le_cosh (Real.pi * z₀.im)
    simp only [hF']
    have := Real.log_le_log (x := 2 * (Real.cos (Real.pi * y) + Real.cosh (Real.pi * z₀.im)))
      (y := 2 * (Real.cos (Real.pi * x) + Real.cosh (Real.pi * z₀.im))) (by linarith) (by linarith)
    linarith
  have anti' : ∀ x y : ℝ, |x| ≤ |y| → |y| < 1 → F' y ≤ F' x := fun x y h h' => by
    have k : ∀ x, F' |x| = F' x := fun x => by rcases abs_choice x with e | e <;> rw [e]; exact even x
    rw [← k x, ← k y]; exact anti _ _ (abs_nonneg _) h h'
  have cont : ∀ S : Set ℝ, (∀ x ∈ S, |x| < 1) → ContinuousOn F S := fun S hS x hx =>
    (d x (hS x hx)).continuousAt.continuousWithinAt
  have aL : ∀ a b : ℝ, -1 < a → b < 1 → (∀ x, a < x → x < b → F' x ≤ 0) → AntitoneOn F (Icc a b) := fun a b ha hb h => by
    have m : ∀ x ∈ Icc a b, |x| < 1 := fun x hx => abs_lt.2 ⟨by linarith [hx.1], by linarith [hx.2]⟩
    refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc a b) (cont _ m)
      (f' := F') (fun x hx => (d x (m x (interior_subset hx))).hasDerivWithinAt) fun x hx => ?_
    rw [interior_Icc] at hx; exact h x hx.1 hx.2
  have left : AntitoneOn F (Ioc (-1) z₀.re) := fun x hx y hy hxy =>
    aL x z₀.re hx.1 (by linarith) (fun t t1 t2 => by
      rw [← z']
      exact anti' _ _ (by rw [abs_of_neg h2, abs_of_neg (by linarith)]; linarith)
        (abs_lt.2 ⟨by linarith [hx.1], by linarith⟩)) ⟨le_rfl, hxy.trans hy.2⟩ ⟨hxy, hy.2⟩ hxy
  have top : F (-z₀.re) = -(action 1 2 0 z₀).re := by rw [odd _ x0, hF]; simp only [ez]
  refine ⟨fun x hx => by have := d x hx; rwa [hF, hF'] at this, fun x hx => by have := odd x hx; rwa [hF] at this,
    hF ▸ left, fun x hx hx1 => ?_⟩
  have goal : F x ≤ F (-z₀.re) := by
    rcases le_total x (-z₀.re) with h | h
    · have m : ∀ t ∈ Icc z₀.re (-z₀.re), |t| < 1 := fun t ht => abs_lt.2 ⟨by linarith [ht.1], by linarith [ht.2]⟩
      refine (monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc z₀.re (-z₀.re)) (cont _ m) (f' := F')
        (fun x hx => (d x (m x (interior_subset hx))).hasDerivWithinAt) fun t ht => ?_) ⟨hx, h⟩ ⟨by linarith, le_rfl⟩ h
      rw [interior_Icc] at ht
      rw [← z']
      exact anti' _ _ (by rw [abs_of_neg h2]; exact abs_le.2 ⟨by linarith [ht.1], ht.2.le⟩) x0
    · refine aL (-z₀.re) x (by linarith) hx1 (fun t t1 t2 => ?_) ⟨le_rfl, h⟩ ⟨h, le_rfl⟩ h
      rw [← z']
      exact anti' _ _ (by rw [abs_of_neg h2, abs_of_pos (by linarith)]; linarith) (abs_lt.2 ⟨by linarith, by linarith⟩)
  rw [top, hF] at goal
  exact goal

end Complex.StateHeight

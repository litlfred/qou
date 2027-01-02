import QOU.Transcendental.MathlibExt.StateHeight.HeightDeriv
import QOU.Transcendental.MathlibExt.StateHeight.ConcaveBound
import QOU.Transcendental.MathlibExt.StateHeight.ReTanNeg

/-!
# The action on the vertical line through a critical point

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 action_line
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- **On the vertical line through a critical point `z₀` with `−1 < Re z₀ < 0` the real part of the action has its only
maximum at `z₀`**, and it falls at least like `min(v², |v|)`. -/
theorem action_line {A D : ℕ} (hAD : 0 < A + D) {m : ℝ} {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0)
    (crit : actionDer A D m z₀ = 0) :
    ∃ κ > 0, ∀ v : ℝ, (action A D m (z₀ + v * I)).re ≤ (action A D m z₀).re - κ * min (v ^ 2) |v| := by
  have re : ∀ v : ℝ, (z₀ + v * I).re = z₀.re := fun v => by simp
  have st : ∀ v : ℝ, |(z₀ + v * I).re| < 1 := fun v => by rw [re, abs_lt]; exact ⟨h1, by linarith⟩
  have pi := Real.pi_pos
  have n0 : (0 : ℝ) < A + D := by exact_mod_cast hAD
  have dl : ∀ v : ℝ, HasDerivAt (fun w : ℂ => z₀ + w * I) (1 * I) v := fun v =>
    ((hasDerivAt_id (v : ℂ)).mul_const I).const_add z₀
  obtain ⟨φ₂, hφ₂⟩ : ∃ φ₂ : ℝ → ℝ, ∀ v, φ₂ v = (A + D) * Real.pi / 4 * (tan (Real.pi * (z₀ + v * I) / 2)).re :=
    ⟨_, fun _ => rfl⟩
  have d1 : ∀ v : ℝ, HasDerivAt (fun v : ℝ => (action A D m (z₀ + v * I)).re) (actionDer A D m (z₀ + v * I) * I).re v := by
    intro v
    have h : HasDerivAt (action A D m) (actionDer A D m (z₀ + v * I)) (z₀ + v * I) := by
      unfold action
      refine ((((hasDerivAt_height (st v)).2.1.const_mul _).sub ((hasDerivAt_pow 2 _).const_mul _)).add
        ((hasDerivAt_id _).const_mul _)).congr_deriv ?_
      rw [actionDer]; push_cast; ring
    have h' := (HasDerivAt.comp (v : ℂ) h (dl v)).congr_deriv (g' := actionDer A D m (z₀ + v * I) * I) (by ring)
    exact h'.real_of_complex
  have d2 : ∀ v : ℝ, HasDerivAt (fun v : ℝ => (actionDer A D m (z₀ + v * I) * I).re) (φ₂ v) v := by
    intro v
    have h : HasDerivAt (actionDer A D m) ((A + D) / 2 * -(Real.pi / 2 * tan (Real.pi * (z₀ + v * I) / 2)) -
        Real.pi * I * (A - D) / 4) (z₀ + v * I) := by
      unfold actionDer
      refine ((((hasDerivAt_height (st v)).2.2.const_mul _).sub ((hasDerivAt_id _).const_mul _)).add_const _).congr_deriv ?_
      ring
    have h' := ((HasDerivAt.comp (v : ℂ) h (dl v)).mul_const I).real_of_complex
    refine h'.congr_deriv ?_
    rw [hφ₂]
    generalize tan (Real.pi * (z₀ + v * I) / 2) = T
    rw [show ((A + D : ℂ) / 2 * -(Real.pi / 2 * T) - Real.pi * I * (A - D) / 4) * (1 * I) * I =
      (((A + D) * Real.pi / 4 : ℝ) : ℂ) * T + ((Real.pi * (A - D) / 4 : ℝ) : ℂ) * I by
        push_cast; linear_combination ((A + D : ℂ) / 2 * -(Real.pi / 2 * T) - Real.pi * I * (A - D) / 4) * I_sq,
      add_re, re_ofReal_mul, re_ofReal_mul, I_re, mul_zero, add_zero]
  have neg : ∀ v, φ₂ v < 0 := fun v => by
    rw [hφ₂]
    exact mul_neg_of_pos_of_neg (by positivity) (re_tan_neg (by rw [re]; exact h1) (by rw [re]; exact h2))
  have cφ : Continuous φ₂ := by
    rw [funext hφ₂]
    refine continuous_const.mul (continuous_re.comp (continuous_iff_continuousAt.2 fun v => ?_))
    have c0 : cos (Real.pi * (z₀ + v * I) / 2) ≠ 0 := fun h => by
      have := slitPlane_ne_zero (hasDerivAt_height (st v)).1; rw [h, mul_zero] at this; exact this rfl
    exact (continuousAt_tan.2 c0).comp (f := fun v : ℝ => (Real.pi * (z₀ + v * I) / 2 : ℂ)) (by fun_prop)
  obtain ⟨x, -, hx⟩ := isCompact_Icc.exists_isMaxOn (s := Icc (-1 : ℝ) 1) ⟨0, by norm_num⟩ cφ.continuousOn
  refine ⟨-φ₂ x / 2, by linarith [neg x], fun v => ?_⟩
  have := concave_bound (κ := -φ₂ x) (by linarith [neg x]) d1 d2 (by simp [crit]) (fun v => (neg v).le)
    (fun v hv => by rw [neg_neg]; exact hx (abs_le.1 hv)) v
  simpa using this

end Complex.StateHeight

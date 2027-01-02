import QOU.Transcendental.MathlibExt.StateAxis.SlopeTail
import QOU.Transcendental.MathlibExt.StateAxis.StripMax
import QOU.Transcendental.MathlibExt.StateAxis.UpperEqAction

/-!
# The size of the integrand on the whole diagonal

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 diag_bound
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.StateHeight in
/-- **On the whole diagonal through a critical point `z₀`** the exponent of the integrand is at most its value at `z₀`, and it decays
linearly outside `|s| ≤ 1`, if the slope has the right sign in the two tails. -/
theorem diag_bound {A D : ℕ} (hAD : A + D = 3) {m : ℝ} {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0)
    (crit : actionDer A D m z₀ = 0) (σ1 : -1 < z₀.re + z₀.im) (σ2 : z₀.re + z₀.im < 0) {κ : ℝ} (hκ : 0 ≤ κ)
    (hup : ∀ E : ℂ, ‖E‖ ≤ Real.exp (-(Real.pi * (1 + (z₀.re + z₀.im)))) →
      A * Real.pi / 2 * (z₀.re + z₀.im) - Real.pi * m + 3 / 2 * ((1 + I) * log (1 + E)).re ≤ -κ)
    (hlo : ∀ E : ℂ, ‖E‖ ≤ Real.exp (Real.pi * (z₀.re + z₀.im)) →
      κ ≤ -(D * Real.pi / 2 * (z₀.re + z₀.im)) - Real.pi * m + 3 / 2 * ((1 + I) * log (1 + E)).re) (s : ℝ) :
    (0 ≤ (z₀ + s * (-1 + I)).im → upper A m (z₀ + s * (-1 + I)) ≤ (-I * action A D m z₀).re +
      (A * Real.pi / 4 + Real.pi * m - Real.pi / 8) - κ * max (|s| - 1) 0) ∧
    ((z₀ + s * (-1 + I)).im ≤ 0 → lower D m (z₀ + s * (-1 + I)) ≤ (-I * action A D m z₀).re +
      (A * Real.pi / 4 + Real.pi * m - Real.pi / 8) - κ * max (|s| - 1) 0) := by
  have pi := Real.pi_pos
  have re : ∀ s : ℝ, (z₀ + s * (-1 + I)).re = z₀.re - s := fun s => by simp; ring
  have im : ∀ s : ℝ, (z₀ + s * (-1 + I)).im = z₀.im + s := fun s => by simp
  obtain ⟨M, hM⟩ : ∃ M, M = (-I * action A D m z₀).re + (A * Real.pi / 4 + Real.pi * m - Real.pi / 8) := ⟨_, rfl⟩
  rw [← hM]
  -- the strip
  have mid : ∀ s : ℝ, z₀.re ≤ s → s < 1 + z₀.re → (0 ≤ (z₀ + s * (-1 + I)).im → upper A m (z₀ + s * (-1 + I)) ≤ M) ∧
      ((z₀ + s * (-1 + I)).im ≤ 0 → lower D m (z₀ + s * (-1 + I)) ≤ M) := fun s s1 s2 => by
    have e := upper_eq_action hAD m (z := z₀ + s * (-1 + I)) (by rw [re, abs_lt]; constructor <;> linarith)
    have t := strip_max hAD h1 h2 (m := m) s1 s2 (fun _ => by simp [crit]) fun _ => by simp [crit]
    exact ⟨fun h => by rw [e.1 h, hM]; linarith, fun h => by rw [e.2 h, hM]; linarith⟩
  rcases le_total s z₀.re with s1 | s1
  · refine ⟨fun h => ?_, fun _ => ?_⟩
    · rw [im] at h; linarith
    have T := (slope_tail D m (z₁ := z₀ + z₀.re * (-1 + I)) (κ := κ)).2 (by rw [im]; linarith) (fun E hE => by
      rw [im, add_comm z₀.im] at hE
      rw [re, im, sub_self, zero_add, add_comm z₀.im]
      exact hlo E hE) (z₀.re - s) (by linarith)
    rw [show z₀ + z₀.re * (-1 + I) + ((z₀.re - s : ℝ) : ℂ) * (1 - I) = z₀ + s * (-1 + I) by push_cast; ring] at T
    have B := (mid z₀.re le_rfl (by linarith)).2 (by rw [im]; linarith)
    have a : max (|s| - 1) 0 ≤ z₀.re - s := max_le (by rw [abs_of_nonpos (by linarith)]; linarith) (by linarith)
    nlinarith [mul_le_mul_of_nonneg_left a hκ]
  rcases lt_or_ge s (1 + z₀.re) with s2 | s2
  · have a : max (|s| - 1) 0 = 0 := max_eq_right (by
      have : |s| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
      linarith)
    rw [a, mul_zero, sub_zero]
    exact mid s s1 s2
  · refine ⟨fun _ => ?_, fun h => ?_⟩
    swap
    · rw [im] at h; linarith
    have T := (slope_tail A m (z₁ := z₀ + ((1 + z₀.re : ℝ) : ℂ) * (-1 + I)) (κ := κ)).1 (by rw [im]; linarith) (fun E hE => by
      rw [im, show z₀.im + (1 + z₀.re) = 1 + (z₀.re + z₀.im) by ring] at hE
      rw [re, im, show z₀.re - (1 + z₀.re) + (z₀.im + (1 + z₀.re)) = z₀.re + z₀.im by ring]
      exact hup E hE) (s - (1 + z₀.re)) (by linarith)
    rw [show z₀ + ((1 + z₀.re : ℝ) : ℂ) * (-1 + I) + ((s - (1 + z₀.re) : ℝ) : ℂ) * (-1 + I) = z₀ + s * (-1 + I) by
      push_cast; ring] at T
    have B : upper A m (z₀ + ((1 + z₀.re : ℝ) : ℂ) * (-1 + I)) ≤ M := by
      have c := ((hasDerivAt_upper A m (z₀ := z₀) (V := -1 + I) (s := 1 + z₀.re)).1
        (by rw [im]; linarith)).continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := Iio (1 + z₀.re)))
      refine le_of_tendsto c ?_
      have : max z₀.re (-z₀.im) < 1 + z₀.re := max_lt (by linarith) (by linarith)
      filter_upwards [Ioo_mem_nhdsLT this] with x hx
      exact (mid x ((le_max_left _ _).trans hx.1.le) hx.2).1 (by rw [im]; linarith [(le_max_right z₀.re (-z₀.im)).trans hx.1.le])
    have a : max (|s| - 1) 0 ≤ s - (1 + z₀.re) := max_le (by rw [abs_of_nonneg (by linarith)]; linarith) (by linarith)
    nlinarith [mul_le_mul_of_nonneg_left a hκ]

end Complex.StateAxis

import QOU.Transcendental.MathlibExt.CyclicPoch.InterpDeriv
import QOU.Transcendental.MathlibExt.CyclicPoch.UpperDeriv
import QOU.Transcendental.MassTheory.FiveTwoVolume.Defs

/-!
# Continuity on the sides of the contour

Archimedean step: T3 continuous_sides
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex _root_.MathlibExt.CyclicPoch ComplexConjugate

/-- The summands on the horizontal sides and the integrand on the vertical sides are continuous. -/
theorem continuous_sides {N : ℕ} (hN : N ≠ 0) :
    (∀ h : ℝ, 0 < h → Continuous fun x : ℝ => upper N (x + h * I)) ∧ (∀ h : ℝ, h < 0 → Continuous fun x : ℝ => lower N (x + h * I)) ∧
      (Continuous fun y : ℝ => integrand N (1 / 2 + y * I)) ∧ Continuous fun y : ℝ => integrand N (-(1 / 2) + y * I) := by
  have hv : ∀ s : ℝ, -1 < s → s < 1 → (∀ n : ℤ, s ≠ n) → Continuous fun y : ℝ => integrand N (s + y * I) := fun s h1 h2 h3 => by
    unfold integrand edge gauss
    refine Continuous.div ?_ (by fun_prop) fun y h0 => ?_
    · refine Continuous.mul (Continuous.mul (by fun_prop) (Continuous.pow ?_ 3)) (by unfold poly step; fun_prop)
      exact continuous_iff_continuousAt.2 fun y => ContinuousAt.comp (f := fun y : ℝ => (s : ℂ) + y * I)
        (hasDerivAt_interp hN (by simp; exact ⟨h1, h2⟩)).continuousAt (by fun_prop)
    · obtain ⟨n, hn⟩ := exp_eq_one_iff.1 (sub_eq_zero.1 h0)
      have : (s : ℂ) + y * I = n := mul_left_cancel₀ two_pi_I_ne_zero (by linear_combination hn)
      have := congrArg re this
      simp at this
      exact h3 n this
  refine ⟨fun h hh => ?_, fun h hh => ?_, ?_, ?_⟩
  · unfold upper gauss
    refine Continuous.mul (by fun_prop) (continuous_exp.comp (continuous_const.mul ?_))
    exact continuous_iff_continuousAt.2 fun x => ContinuousAt.comp (f := fun x : ℝ => (x : ℂ) + h * I)
      (hasDerivAt_upperLog hN (by simpa using hh)).continuousAt (by fun_prop)
  · unfold lower gauss
    refine Continuous.mul (by fun_prop) (Continuous.pow (Continuous.mul (by fun_prop) (continuous_conj.comp (continuous_exp.comp ?_))) 3)
    exact continuous_iff_continuousAt.2 fun x => ContinuousAt.comp (f := fun x : ℝ => conj ((x : ℂ) + h * I))
      (hasDerivAt_upperLog hN (by simpa using hh)).continuousAt (continuous_conj.comp (by fun_prop)).continuousAt
  · have := hv (1 / 2) (by norm_num) (by norm_num) fun n h => by
      have h4 : (1 : ℝ) = ((2 * n : ℤ) : ℝ) := by push_cast; linarith
      have h4 : (1 : ℤ) = 2 * n := by exact_mod_cast h4
      omega
    simpa using this
  · have := hv (-(1 / 2)) (by norm_num) (by norm_num) fun n h => by
      have h4 : (-1 : ℝ) = ((2 * n : ℤ) : ℝ) := by push_cast; linarith
      have h4 : (-1 : ℤ) = 2 * n := by exact_mod_cast h4
      omega
    simpa using this

end QOU.Mass.FiveTwoVolume

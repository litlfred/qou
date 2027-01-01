import QOU.Transcendental.MathlibExt.CyclicPoch.UpperAsymp
import QOU.Transcendental.MassTheory.FiveTwoVolume.AmpDefs

/-!
# The amplitude for large `N`

Archimedean step: T3 amp_eq
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex QOU.MathlibExt _root_.MathlibExt.CyclicPoch

/-- `amp N τ = exp (-πiτ + (3/2) log (1 - e^{2πiτ}) + ε)/(e^{2πiNτ} - 1)` with `|ε| ≤ C/N`, uniformly for `|τ| ≤ A` on a horizontal line. -/
theorem amp_eq {η : ℝ} (hη : 0 < η) {A : ℝ} (hA : 0 ≤ A) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ N : ℕ, N ≠ 0 → ∀ τ : ℂ, τ.im = η → ‖τ‖ ≤ A → ∃ ε : ℂ, ‖ε‖ ≤ C / N ∧
      amp N τ = cexp (-(Real.pi * I * τ) + 3 / 2 * log (1 - cexp (2 * Real.pi * I * τ)) + ε) / (cexp (2 * Real.pi * I * (N * τ)) - 1) := by
  have hr : Real.exp (-(2 * Real.pi * η)) < 1 := Real.exp_lt_one_iff.2 (by have := mul_pos Real.pi_pos hη; linarith)
  obtain ⟨C, hC, h⟩ := upperLog_asymp (Real.exp_pos _).le hr hA
  refine ⟨3 * C, by positivity, fun N hN τ hτ hA2 => ?_⟩
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have e1 : 2 * Real.pi * I / N * (N * τ) = 2 * Real.pi * I * τ := by field_simp
  have hn : ‖cexp (2 * Real.pi * I * τ)‖ = Real.exp (-(2 * Real.pi * η)) := by
    rw [norm_exp]
    have : (2 * Real.pi * I * τ).re = -(2 * Real.pi * τ.im) := by
      rw [show 2 * Real.pi * I * τ = ((2 * Real.pi : ℝ) : ℂ) * (I * τ) by push_cast; ring, re_ofReal_mul]; simp
    rw [this, hτ]
  have h1 := h N hN (N * τ) (by rw [e1, hn]) (by rw [norm_mul, Complex.norm_natCast, mul_comm]; gcongr)
  rw [e1] at h1
  refine ⟨3 * (upperLog N (N * τ) - (-(N / (2 * Real.pi * I)) * cLiTwo (cexp (2 * Real.pi * I * τ)) + log (1 - cexp (2 * Real.pi * I * τ)) / 2)), ?_, ?_⟩
  · rw [norm_mul, RCLike.norm_ofNat, mul_div_assoc]; gcongr
  · rw [amp, upper, gauss, ← exp_add, ← exp_add, phase]
    congr 2
    field_simp; ring

end QOU.Mass.FiveTwoVolume

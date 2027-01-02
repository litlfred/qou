import QOU.BraidsAndKnots.NeumannFrames.Tilt
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# The turning function in a cusp

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_turn_function
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Archimedean.HyperbolicVolume

/-- **The turning function in a cusp.** It is `1 - (5 T / t) exp (2 π i y / Y)` for `t ≤ 10 T` and `1` for `t ≥ 15 T`. It has the period `Y` in the
direction `y`, and its zeros are the lines `t = 5 T`, `y ∈ ℤ Y`. -/
theorem exists_turn_function {T Y : ℝ} (hT : 0 < T) (hY : 0 < Y) : ∃ w : (Fin 3 → ℝ) → ℂ, ContDiffOn ℝ (⊤ : ℕ∞) w upperHalfSpace ∧
    (∀ p ∈ upperHalfSpace, w p = 0 ↔ p ∈ cuspAxis T Y) ∧
    (∀ p ∈ upperHalfSpace, p 2 ≤ 10 * T → w p = 1 - ((5 * T / p 2 : ℝ) : ℂ) * Complex.exp (2 * Real.pi * Complex.I * ((p 1 / Y : ℝ) : ℂ))) ∧
    (∀ p, 15 * T ≤ p 2 → w p = 1) ∧ ∀ p q : Fin 3 → ℝ, q 2 = p 2 → (∃ n : ℤ, q 1 = p 1 + n * Y) → w q = w p := by
  let κ : ℝ → ℝ := fun t => Real.smoothTransition (3 - t / (5 * T))
  let φ : ℝ → ℝ := fun t => κ t * (5 * T / t)
  let ex : ℝ → ℂ := fun x => Complex.exp (2 * Real.pi * Complex.I * (x : ℂ))
  let w : (Fin 3 → ℝ) → ℂ := fun p => 1 - ((φ (p 2) : ℝ) : ℂ) * ex (p 1 / Y)
  have h5 : 0 < 5 * T := by positivity
  have hκ1 : ∀ t, t ≤ 10 * T → κ t = 1 := fun t ht => Real.smoothTransition.one_of_one_le (by
    have : t / (5 * T) ≤ 2 := (div_le_iff₀ h5).2 (by linarith)
    linarith)
  have hκ0 : ∀ t, 15 * T ≤ t → κ t = 0 := fun t ht => Real.smoothTransition.zero_of_nonpos (by
    have : 3 ≤ t / (5 * T) := (le_div_iff₀ h5).2 (by linarith)
    linarith)
  have hex1 : ∀ x : ℝ, ‖ex x‖ = 1 := fun x => by
    show ‖Complex.exp _‖ = 1
    rw [show 2 * (Real.pi : ℂ) * Complex.I * x = ((2 * Real.pi * x : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.norm_exp_ofReal_mul_I]
  have hexn : ∀ (x : ℝ) (n : ℤ), ex (x + n) = ex x := fun x n => by
    show Complex.exp _ = Complex.exp _
    rw [Complex.ofReal_add, Complex.ofReal_intCast, mul_add, Complex.exp_add, show 2 * (Real.pi : ℂ) * Complex.I * n = n * (2 * Real.pi * Complex.I) by ring,
      Complex.exp_int_mul_two_pi_mul_I, mul_one]
  have hφ0 : ∀ t, 0 < t → 0 ≤ φ t := fun t ht => mul_nonneg (Real.smoothTransition.nonneg _) (by positivity)
  refine ⟨w, ?_, fun p hp => ?_, fun p hp ht => ?_, fun p ht => ?_, ?_⟩
  · have hc1 : ContDiff ℝ (⊤ : ℕ∞) fun p : Fin 3 → ℝ => p 1 := contDiff_apply ℝ (fun _ => ℝ) 1
    have hc2 : ContDiff ℝ (⊤ : ℕ∞) fun p : Fin 3 → ℝ => p 2 := contDiff_apply ℝ (fun _ => ℝ) 2
    have hφ : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : Fin 3 → ℝ => φ (p 2)) upperHalfSpace :=
      (Real.smoothTransition.contDiff.comp (contDiff_const.sub (hc2.div_const _))).contDiffOn.mul
        (contDiffOn_const.div hc2.contDiffOn fun p hp => ne_of_gt hp)
    refine contDiffOn_const.sub ((Complex.ofRealCLM.contDiff.comp_contDiffOn hφ).mul (ContDiff.contDiffOn (ContDiff.cexp (contDiff_const.mul ?_))))
    exact Complex.ofRealCLM.contDiff.comp (hc1.div_const Y)
  · have hp' : 0 < p 2 := hp
    constructor
    · intro h0
      have h1 : ((φ (p 2) : ℝ) : ℂ) * ex (p 1 / Y) = 1 := (sub_eq_zero.1 h0).symm
      have h2 : φ (p 2) = 1 := by
        have := congrArg norm h1
        rwa [norm_mul, hex1, mul_one, Complex.norm_real, Real.norm_of_nonneg (hφ0 _ hp'), norm_one] at this
      have h3 : p 2 = 5 * T := by
        have h4 : p 2 ≤ 5 * T := by
          by_contra hlt
          push_neg at hlt
          have h5' : 5 * T / p 2 < 1 := (div_lt_one hp').2 hlt
          have h6 : φ (p 2) ≤ 1 * (5 * T / p 2) := mul_le_mul_of_nonneg_right (Real.smoothTransition.le_one _) (by positivity)
          linarith
        have h7 : φ (p 2) = 5 * T / p 2 := by show κ (p 2) * _ = _; rw [hκ1 _ (by linarith), one_mul]
        rw [h7, div_eq_one_iff_eq hp'.ne'] at h2
        exact h2.symm
      refine ⟨h3, ?_⟩
      rw [h2, Complex.ofReal_one, one_mul] at h1
      obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 h1
      refine ⟨n, (div_eq_iff hY.ne').1 ?_⟩
      have h8 : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := Complex.two_pi_I_ne_zero
      have h9 : ((p 1 / Y : ℝ) : ℂ) = n := mul_left_cancel₀ h8 (by rw [hn]; ring)
      exact_mod_cast h9
    · rintro ⟨h1, n, h2⟩
      show 1 - ((κ (p 2) * (5 * T / p 2) : ℝ) : ℂ) * ex (p 1 / Y) = 0
      rw [hκ1 _ (by linarith), h1, div_self h5.ne', h2, mul_div_cancel_right₀ _ hY.ne', ← zero_add (n : ℝ), hexn]
      simp [ex]
  · show 1 - ((κ (p 2) * (5 * T / p 2) : ℝ) : ℂ) * ex (p 1 / Y) = _
    rw [hκ1 _ ht, one_mul]
  · show 1 - ((κ (p 2) * (5 * T / p 2) : ℝ) : ℂ) * ex (p 1 / Y) = _
    rw [hκ0 _ ht, zero_mul, Complex.ofReal_zero, zero_mul, sub_zero]
  · rintro p q h1 ⟨n, h2⟩
    show 1 - ((φ (q 2) : ℝ) : ℂ) * ex (q 1 / Y) = 1 - ((φ (p 2) : ℝ) : ℂ) * ex (p 1 / Y)
    rw [h1, h2, add_div, mul_div_cancel_right₀ _ hY.ne', hexn]

end QOU.HyperbolicVolume.Neumann

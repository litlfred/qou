import QOU.Transcendental.StandardModel.LambRealStateCut.Channels
import QOU.Transcendental.StandardModel.LambRealStateCut.EvenPart
import QOU.Transcendental.StandardModel.LambRealStateCut.Kernel

/-!
# The electron–photon channel

The even part of the integrand is a combination of `1/(1+w²c²)²`, `1/(1+w²c²)` and a constant. With the
self-energy term this gives the bracket of the literature cut that is present for all `t`.

Archimedean step: T3 photon_part

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

theorem photon_part {w : ℝ} (hw : w ≠ 0) :
    ((w : ℂ) ^ 2 / 4) * (photonCut w / 4 + selfCut w)
      = ((w ^ 2 * (1 / 2 - w ^ 2 / (8 * (1 + w ^ 2)) + 2 / w ^ 2
          - cutCoeff (w ^ 2) * Real.arctan w / w) : ℝ) : ℂ) := by
  have hz : ∀ x : ℝ, (1 + I * x : ℂ) ≠ 0 := fun x h => by
    have := congrArg Complex.re h; simp at this
  have hev : ∀ c : ℝ,
      (photonIntegrand w c + photonIntegrand w (-c)) / 2
        = (((w ^ 2 + 1) ^ 2 * (w ^ 2 + 4) * 8 / w ^ 4 / (1 + w ^ 2 * c ^ 2) ^ 2
            + -(2 * (w ^ 2 + 1) * (w ^ 2 + 2) * (w ^ 2 + 12) / w ^ 4) / (1 + w ^ 2 * c ^ 2)
            + 2 * (w ^ 4 + 10 * w ^ 2 + 8) / (w ^ 2 * (1 + w ^ 2)) + 0 * c ^ 2 : ℝ) : ℂ) := by
    intro c
    have h1 := hz (w * c)
    have h2 := hz (-(w * c))
    have hs : (1 + (w : ℂ) ^ 2) ≠ 0 := by
      have : (1 + w ^ 2 : ℝ) ≠ 0 := by positivity
      exact_mod_cast this
    have hw2 : (w : ℂ) ^ 2 = -(I * w) ^ 2 := by rw [mul_pow, I_sq]; ring
    have hw4 : (w : ℂ) ^ 4 = (I * w) ^ 4 := by rw [mul_pow, I_pow_four]; ring
    have ha : I * (w : ℂ) ≠ 0 := mul_ne_zero I_ne_zero (by exact_mod_cast hw)
    push_cast at h1 h2 ⊢
    simp only [photonIntegrand, vertexNum, spanNum, ofReal_neg]
    rw [hw2] at hs
    rw [mul_neg, ← mul_assoc] at h2
    rw [← mul_assoc] at h1
    simp only [hw2, hw4]
    generalize I * (w : ℂ) = a at *
    rw [show (1 + -a ^ 2 * (c : ℂ) ^ 2) = (1 + a * c) * (1 + -(a * c)) by ring]
    simp only [mul_neg (a : ℂ) (c : ℂ)]
    generalize (c : ℂ) = c at *
    field_simp
    ring
  have hco : Continuous (photonIntegrand w) := by
    have hs : (1 + (w : ℂ) ^ 2) ≠ 0 := by
      have : (1 + w ^ 2 : ℝ) ≠ 0 := by positivity
      exact_mod_cast this
    have hw0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw
    have hd : ∀ c : ℝ, -2 * ((w : ℂ) ^ 2 / (2 * (1 + w ^ 2)) * (1 + I * w * c)) ≠ 0 := fun c => by
      have := hz (w * c)
      push_cast at this
      rw [← mul_assoc] at this
      exact mul_ne_zero (by norm_num) (mul_ne_zero (div_ne_zero (pow_ne_zero 2 hw0)
        (mul_ne_zero two_ne_zero hs)) this)
    unfold photonIntegrand vertexNum spanNum
    refine Continuous.add ((Continuous.div ?_ ?_ hd).div_const _)
      (Continuous.div ?_ ?_ fun c => pow_ne_zero 2 (hd c)) <;> fun_prop
  have hw0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw
  have hs : (1 + (w : ℂ) ^ 2) ≠ 0 := by
    have : (1 + w ^ 2 : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have hI : ((I * w) ^ 2 : ℂ) = -(w : ℂ) ^ 2 := by rw [mul_pow, I_sq]; ring
  rw [photonCut, integral_even_part hco]
  simp only [hev]
  rw [intervalIntegral.integral_ofReal, integral_kernel hw, selfCut, selfNum, hI, cutCoeff]
  push_cast
  generalize (↑(Real.arctan w) : ℂ) = A
  field_simp
  ring

end QOU.StandardModel.LambRealStateCut

/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealTetSideForms
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The placed chimney is positively oriented

The ideal vertices of the chimney over the triangle inscribed in the unit circle with angles
`(α, β, γ)` are `∞` and `e^{iθ}`, `θ = t, t + 2γ, t + 2γ + 2α`. Their orientation
`orient4 = Φ_{p₁p₂p₃}(∞)` (`QOU.Core.IdealFaceForm`) is

  `orient4 (stdV p₁ p₂ p₃) = 8 sin α sin β sin γ · i`,

positive when the angles are (the classical `sin 2α + sin 2γ − sin 2(α + γ) =
4 sin α sin γ sin(α + γ)`).

Archimedean (ℝ): `exp`, `sin`, `cos`, `π` — §7c.

Archimedean step: T3 orient4_stdV_exp

-- Ref: [milnor1982] §1 (the ideal tetrahedron over an inscribed triangle)
-/

namespace QOU.Archimedean.IdealPoincareFaceStep

open QOU.Core.IdealFaceForm QOU.Core.IdealTetSideForms Real

/-- **The orientation of the chimney's vertices.** -/
theorem orient4_stdV_exp {t α β γ : ℝ} (hsum : α + β + γ = π) :
    orient4 (stdV (Complex.exp (t * Complex.I)) (Complex.exp ((t + 2 * γ : ℝ) * Complex.I))
        (Complex.exp ((t + 2 * γ + 2 * α : ℝ) * Complex.I))) =
      ((8 * sin α * sin β * sin γ : ℝ) : ℂ) * Complex.I := by
  have hβ : β = π - (α + γ) := by linarith
  have hsβ : sin β = sin α * cos γ + cos α * sin γ := by
    rw [hβ, sin_pi_sub, sin_add]
  rw [orient4, faceForm_eq_im]
  congr 2
  have s1 : stdV (Complex.exp (t * Complex.I)) (Complex.exp ((t + 2 * γ : ℝ) * Complex.I))
      (Complex.exp ((t + 2 * γ + 2 * α : ℝ) * Complex.I)) 1 =
      (Complex.exp (t * Complex.I), 1) := rfl
  have s2 : stdV (Complex.exp (t * Complex.I)) (Complex.exp ((t + 2 * γ : ℝ) * Complex.I))
      (Complex.exp ((t + 2 * γ + 2 * α : ℝ) * Complex.I)) 2 =
      (Complex.exp ((t + 2 * γ : ℝ) * Complex.I), 1) := rfl
  have s3 : stdV (Complex.exp (t * Complex.I)) (Complex.exp ((t + 2 * γ : ℝ) * Complex.I))
      (Complex.exp ((t + 2 * γ + 2 * α : ℝ) * Complex.I)) 3 =
      (Complex.exp ((t + 2 * γ + 2 * α : ℝ) * Complex.I), 1) := rfl
  have s0 : stdV (Complex.exp (t * Complex.I)) (Complex.exp ((t + 2 * γ : ℝ) * Complex.I))
      (Complex.exp ((t + 2 * γ + 2 * α : ℝ) * Complex.I)) 0 = (1, 0) := rfl
  rw [s0, s1, s2, s3, faceT_std0]
  simp only [mul_zero, zero_sub, star_neg, mul_neg, neg_neg, mul_one, star_one]
  simp only [Complex.mul_im, Complex.sub_re, Complex.sub_im, Complex.star_def,
    Complex.conj_re, Complex.conj_im, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  rw [hsβ]
  simp only [cos_add, sin_add, cos_two_mul, sin_two_mul]
  have ht := sin_sq_add_cos_sq t
  have ha := sin_sq_add_cos_sq α
  have hg := sin_sq_add_cos_sq γ
  linear_combination
    (-8 * cos α ^ 2 * cos γ * sin γ + 16 * cos α * cos γ ^ 4 * sin α +
      16 * cos α * cos γ ^ 2 * sin α * sin γ ^ 2 - 24 * cos α * cos γ ^ 2 * sin α +
      8 * cos α * sin α + 8 * cos γ * sin γ) * ht +
    (-8 * cos γ * sin γ) * ha + (16 * cos α * cos γ ^ 2 * sin α - 8 * cos α * sin α) * hg

end QOU.Archimedean.IdealPoincareFaceStep

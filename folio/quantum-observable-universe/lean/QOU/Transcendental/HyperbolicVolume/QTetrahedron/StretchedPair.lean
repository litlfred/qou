import QOU.Core.FigureEightStretchedPair
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

set_option autoImplicit false

/-!
# The pair of tetrahedra with meridian holonomy `q`: `stretched_pair`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `stretched_pair`

-- Ref: [thurston1978] eq. 4.6.1
-- Ref: [murakami-h2010] §5.2
-/

open Complex

namespace QOU.HyperbolicVolume.QTetrahedron
open QOU.Core.FigureEightStretchedPair

/-- **The stretched pair.** Let `q > 0` with `q² - 3q + 1 < 0`. There is exactly one pair of
shapes `z₀, z₁` with `z₁` in the upper half plane that satisfies the edge equation of the
figure-eight gluing and has meridian holonomy `z₀ (1 - z₁) = q`. Both shapes lie in the upper
half plane, and `|z₀|² = q`, `|z₁|² = q⁻¹`. -/
theorem stretched_pair {q : ℝ} (hq : 0 < q) (hd : q ^ 2 - 3 * q + 1 < 0) :
    ∃ z₀ z₁ : ℂ, (Stretched (q : ℂ) z₀ z₁ ∧ 0 < z₀.im ∧ 0 < z₁.im ∧
        normSq z₀ = q ∧ normSq z₁ = q⁻¹) ∧
      ∀ y₀ y₁ : ℂ, Stretched (q : ℂ) y₀ y₁ → 0 < y₁.im → y₀ = z₀ ∧ y₁ = z₁ := by
  have D := (discriminant_neg_iff hq (mul_inv_cancel₀ hq.ne')).mpr hd
  have hu : (q : ℂ) * ((q⁻¹ : ℝ) : ℂ) = 1 := by
    rw [← ofReal_mul, mul_inv_cancel₀ hq.ne', ofReal_one]
  set t : ℝ := 1 - q + q⁻¹ with ht
  set r : ℝ := √(4 * q⁻¹ - t ^ 2) with hr
  have r0 : 0 < r := Real.sqrt_pos.mpr (by linarith)
  have r2 : r ^ 2 = 4 * q⁻¹ - t ^ 2 := Real.sq_sqrt (by linarith)
  have hi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
  -- the quadratic of `stretched_iff`, in real and imaginary parts
  have quad : ∀ y : ℂ, y ^ 2 - (1 - (q : ℂ) + ((q⁻¹ : ℝ) : ℂ)) * y + ((q⁻¹ : ℝ) : ℂ) = 0 ↔
      y.re ^ 2 - y.im ^ 2 - t * y.re + q⁻¹ = 0 ∧ 2 * y.re * y.im - t * y.im = 0 := by
    intro y
    have c : (1 - (q : ℂ) + ((q⁻¹ : ℝ) : ℂ)) = ((t : ℝ) : ℂ) := by rw [ht]; push_cast; ring
    rw [c, Complex.ext_iff]
    simp only [sq, add_re, sub_re, mul_re, ofReal_re, ofReal_im, zero_re, add_im, sub_im, mul_im,
      zero_im]
    constructor
    · rintro ⟨a, b⟩; exact ⟨by linear_combination a, by linear_combination b⟩
    · rintro ⟨a, b⟩; exact ⟨by linear_combination a, by linear_combination b⟩
  refine ⟨⟨t / 2 + (q - q⁻¹), r / 2⟩, ⟨t / 2, r / 2⟩, ⟨?_, by simpa using r0, by simpa using r0,
    ?_, ?_⟩, ?_⟩
  · refine (stretched_iff hu).mpr ⟨?_, (quad _).mpr ⟨?_, ?_⟩⟩
    · apply Complex.ext <;> simp
    · linear_combination -(1 / 4 : ℝ) * r2
    · ring
  · rw [normSq_mk]
    linear_combination (1 / 4 : ℝ) * r2 + (q - q⁻¹) * ht - 0 * hi
  · rw [normSq_mk]
    linear_combination (1 / 4 : ℝ) * r2
  · intro y₀ y₁ h him
    obtain ⟨d, e⟩ := (stretched_iff hu).mp h
    obtain ⟨a, b⟩ := (quad y₁).mp e
    have hre : y₁.re = t / 2 := by
      have : y₁.im * (2 * y₁.re - t) = 0 := by linear_combination b
      linarith [(mul_eq_zero.mp this).resolve_left him.ne']
    have him' : y₁.im = r / 2 := by
      have : (y₁.im - r / 2) * (y₁.im + r / 2) = 0 := by
        rw [hre] at a; linear_combination -a - (1 / 4 : ℝ) * r2
      linarith [(mul_eq_zero.mp this).resolve_right (by positivity)]
    have h1 : y₁ = ⟨t / 2, r / 2⟩ := Complex.ext hre him'
    refine ⟨?_, h1⟩
    have : y₀ = y₁ + ((q : ℂ) - ((q⁻¹ : ℝ) : ℂ)) := by linear_combination d
    rw [this, h1]
    apply Complex.ext <;> simp

end QOU.HyperbolicVolume.QTetrahedron

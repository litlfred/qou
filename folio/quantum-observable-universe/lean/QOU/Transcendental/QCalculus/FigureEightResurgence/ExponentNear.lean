import QOU.Transcendental.QCalculus.FigureEightResurgence.ExpoNear
import QOU.Transcendental.QCalculus.FigureEightResurgence.SaddleZero
import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralRatio
import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralTwoThirds
import QOU.Transcendental.QCalculus.FigureEightResurgence.ExpoBound

/-!
# The Gaussian at the saddle

One step of the chain in `FigureEightResurgence.lean`.

Integrate the pointwise expansion. The linear term vanishes by the saddle point equation.

Archimedean step: T3 exponent_near
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The exponent near the saddle**: `V/(2πt) − ∫ expo = −√3 π y² + O(√t)`. -/
theorem exponent_near (y : ℝ) : ∃ K : ℝ, ∀ t : ℝ, 0 < t → t ≤ 1 →
    ‖(volR / t : ℂ) - (∫ s in Ioi (0 : ℝ), expo t (-(2 / 3) + (2 * y * √t : ℝ) * I) s) + (√3 * Real.pi * y ^ 2 : ℝ)‖ ≤
      √t * K := by
  refine ⟨∫ s in Ioi (0 : ℝ), (40 * |y| ^ 3 + |y| + 1) * (300 * Real.exp (-(1 / 6) * s)), fun t t0 t1 => ?_⟩
  obtain ⟨i1, v1⟩ := integral_two_thirds
  obtain ⟨i2, v2⟩ := saddle_zero
  obtain ⟨i3, v3⟩ := integral_ratio
  have rθ : (-(2 / 3) + (2 * y * √t : ℝ) * I : ℂ).re = -(2 / 3) := by
    rw [add_re, re_ofReal_mul, I_re, mul_zero, add_zero, show (-(2 / 3) : ℂ) = ((-(2 / 3) : ℝ) : ℂ) by push_cast; rfl,
      ofReal_re]
  obtain ⟨C, hC⟩ := expo_bound t0 (sub_pos.2 (by linarith : (2 / 3 : ℝ) < 1 + t))
    (R := ‖(-(2 / 3) + (2 * y * √t : ℝ) * I : ℂ)‖) (norm_nonneg _)
  have i4 : IntegrableOn (expo t (-(2 / 3) + (2 * y * √t : ℝ) * I)) (Ioi 0) := by
    refine ((integrable_inv_one_add_sq.const_mul C).integrableOn).mono' ?_
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun s hs =>
        hC _ le_rfl (by rw [rθ, abs_neg, abs_of_pos (by norm_num)]; linarith) s hs))
    exact (by unfold expo; fun_prop : Measurable (expo t (-(2 / 3) + (2 * y * √t : ℝ) * I))).aestronglyMeasurable
  have j1 := (i1.const_mul (1 / t)).ofReal (𝕜 := ℂ)
  have j2 := ((i2.const_mul (2 * y * √t / t)).ofReal (𝕜 := ℂ)).mul_const I
  have j3 := (i3.const_mul (2 * y ^ 2)).ofReal (𝕜 := ℂ)
  have lin : ∀ f₁ f₂ f₃ f₄ : ℝ → ℂ, IntegrableOn f₁ (Ioi 0) → IntegrableOn f₂ (Ioi 0) → IntegrableOn f₃ (Ioi 0) →
      IntegrableOn f₄ (Ioi 0) → ∫ s in Ioi (0 : ℝ), (f₁ s - f₂ s - f₃ s + f₄ s) = (∫ s in Ioi (0 : ℝ), f₁ s) -
        (∫ s in Ioi (0 : ℝ), f₂ s) - (∫ s in Ioi (0 : ℝ), f₃ s) + ∫ s in Ioi (0 : ℝ), f₄ s := by
    intro f₁ f₂ f₃ f₄ h1 h2 h3 h4
    have e1 := integral_add ((h1.sub h2).sub h3) h4
    have e2 := integral_sub (h1.sub h2) h3
    have e3 := integral_sub h1 h2
    simp only [Pi.sub_apply] at e1 e2 e3
    rw [e1, e2, e3]
  have w1 : ∫ s in Ioi (0 : ℝ), ((1 / t * ((2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2) : ℝ) : ℂ) = volR / t := by
    rw [integral_complex_ofReal, integral_const_mul, v1]; push_cast; ring
  have w2 : ∫ s in Ioi (0 : ℝ), ((2 * y * √t / t * ((1 - s * Real.cosh (2 / 3 * s) / Real.sinh s) / s ^ 2) : ℝ) : ℂ) * I = 0 := by
    rw [integral_mul_const, integral_complex_ofReal, integral_const_mul, v2]; simp
  have w3 : ∫ s in Ioi (0 : ℝ), ((2 * y ^ 2 * (Real.sinh (2 / 3 * s) / Real.sinh s) : ℝ) : ℂ) = (√3 * Real.pi * y ^ 2 : ℝ) := by
    rw [integral_complex_ofReal, integral_const_mul, v3]; push_cast; ring
  have ig : IntegrableOn (fun s : ℝ => √t * ((40 * |y| ^ 3 + |y| + 1) * (300 * Real.exp (-(1 / 6) * s)))) (Ioi 0) :=
    (((integrableOn_exp_mul_Ioi (by norm_num) 0).const_mul 300).const_mul _).const_mul _
  have b := norm_integral_le_of_norm_le ig
    ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun s hs => expo_near (y := y) t0 t1 hs))
  rw [integral_const_mul] at b
  rw [← w1, ← w3]
  refine (le_of_eq ?_).trans b
  congr 1
  have l := lin _ _ _ _ j1 i4 j2 j3
  refine Eq.trans ?_ l.symm
  refine congrArg₂ (· + ·) ?_ rfl
  refine Eq.trans ?_ (congrArg (fun z => _ - z) w2.symm)
  rw [sub_zero]; rfl

end QOU.QCalculus.FigureEightResurgence

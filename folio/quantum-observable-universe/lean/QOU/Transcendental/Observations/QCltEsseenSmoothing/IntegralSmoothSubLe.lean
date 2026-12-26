import QOU.Transcendental.Observations.QCltEsseenSmoothing.NormSmoothSubLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 12 of 28: `integral_smooth_sub_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_smooth_sub_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Frequency

/-- **The frequency integral.** For continuous `P` with `|P| ≤ 1` and
`|P(t) − e^{−t²/2}| ≤ C|t|³e^{−t²/4}` on `|t| ≤ T`:
`∫ |P(t)e^{−vt²/2} − e^{−t²/2}| dt ≤ 2C·J(4) + (2/T²)·J(1/v) + (v/2)·J(1)`,
`J(s) = s√(2πs)`. -/
theorem integral_smooth_sub_le {P : ℝ → ℂ} (hPc : Continuous P) (hP : ∀ t, ‖P t‖ ≤ 1)
    {v : ℝ≥0} (hv : v ≠ 0) {C T : ℝ} (hC : 0 ≤ C) (hT : 0 < T)
    (h : ∀ t, |t| ≤ T → ‖P t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4)) :
    ∫ t : ℝ, ‖P t * (Real.exp (-(v / 2) * t ^ 2) : ℂ) - (Real.exp (-t ^ 2 / 2) : ℂ)‖
      ≤ 2 * C * (4 * √(2 * π * 4)) + 2 / T ^ 2 * ((v : ℝ)⁻¹ * √(2 * π * (v : ℝ)⁻¹))
        + v / 2 * (1 * √(2 * π * 1)) := by
  have hv0 : (0 : ℝ) < v := by positivity
  have hev : ∀ t : ℝ, Real.exp (-(v / 2) * t ^ 2) = Real.exp (-t ^ 2 / (2 * (v : ℝ)⁻¹)) :=
    fun t => by congr 1; field_simp
  have I4 := integrable_sq_mul_exp (s := 4) (by norm_num)
  have Iv := integrable_sq_mul_exp (s := (v : ℝ)⁻¹) (by positivity)
  have I1 := integrable_sq_mul_exp (s := 1) (by norm_num)
  have J4 := integral_sq_mul_exp (s := 4) (by norm_num)
  have Jv := integral_sq_mul_exp (s := v⁻¹) (inv_ne_zero hv)
  have J1 := integral_sq_mul_exp (s := 1) one_ne_zero
  push_cast at J4 Jv J1
  set H : ℝ → ℝ := fun t => 2 * C * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)))
    + 2 / T ^ 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * (v : ℝ)⁻¹)))
    + v / 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 1))) with hH
  have hHi : Integrable H :=
    ((I4.const_mul _).add (Iv.const_mul _)).add (I1.const_mul _)
  have hle : ∀ t, ‖P t * (Real.exp (-(v / 2) * t ^ 2) : ℂ) - (Real.exp (-t ^ 2 / 2) : ℂ)‖
      ≤ H t := fun t => by
    have := norm_smooth_sub_le (hP t) hv0.le hC hT t (h t)
    simp only [hH]; rw [← hev]; exact this
  have hLi : Integrable (fun t : ℝ =>
      ‖P t * (Real.exp (-(v / 2) * t ^ 2) : ℂ) - (Real.exp (-t ^ 2 / 2) : ℂ)‖) :=
    hHi.mono' (by fun_prop) (Filter.Eventually.of_forall fun t => by
      rw [Real.norm_of_nonneg (norm_nonneg _)]; exact hle t)
  refine (integral_mono hLi hHi hle).trans_eq ?_
  have hf : Integrable (fun t : ℝ => 2 * C * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)))
      + 2 / T ^ 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * (v : ℝ)⁻¹)))) :=
    (I4.const_mul _).add (Iv.const_mul _)
  simp only [hH]
  rw [integral_add hf (I1.const_mul _), integral_add (I4.const_mul _) (Iv.const_mul _),
    integral_const_mul, integral_const_mul, integral_const_mul, J4, Jv, J1]

end Frequency


/-! ## 3. A finitely supported law, its Gaussian smoothing, and their densities -/


section Atomic


variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)


/-- The characteristic function `t ↦ Σ_λ w_λ e^{i t λ/σ}` of the atoms `λ/σ`. -/
noncomputable def psi (t : ℝ) : ℂ := ∑ l ∈ Λ, (w l : ℂ) * cexp (((l / σ) * t : ℝ) * I)

/-! The discrete distribution function `Fd` and its algebraic/Chebyshev lemmas live in
`QOU.Core.QCltEsseenSmoothingAlgebra` (over any strictly ordered commutative ring) and are
re-exported here under their original names. -/

export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)


/-- The distribution function of the atoms smoothed by `𝒩(0, v)`. -/
noncomputable def Fs (v : ℝ≥0) (a : ℝ) : ℝ :=
  ∑ l ∈ Λ, w l * (gaussianReal (l / σ) v).real (Iic a)

/-- The density of the smoothed law. -/
noncomputable def fs (v : ℝ≥0) (x : ℝ) : ℝ := ∑ l ∈ Λ, w l * gaussianPDFReal (l / σ) v x

/-- The standard normal distribution function `Φ`. -/
noncomputable def Phi (a : ℝ) : ℝ := (gaussianReal 0 1).real (Iic a)

end Atomic

end QOU.Observations.QCltEsseenSmoothing

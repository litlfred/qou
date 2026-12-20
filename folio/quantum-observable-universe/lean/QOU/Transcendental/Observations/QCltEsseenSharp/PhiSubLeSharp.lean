import QOU.Transcendental.Observations.QCltEsseenSharp.AbsSmoothLe

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `Phi_sub_le_sharp`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

/-- `Φ` is `(2π)^{−1/2}`-Lipschitz. -/
theorem Phi_sub_le_sharp {a b : ℝ} (hab : a ≤ b) :
    (gaussianReal 0 1).real (Iic b) - (gaussianReal 0 1).real (Iic a)
      ≤ (√(2 * π))⁻¹ * (b - a) := by
  rw [gaussianReal_Iic_sub 0 one_ne_zero hab]
  have h := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Ioc a b)
    (f := gaussianPDFReal 0 1) (C := (√(2 * π))⁻¹) (by simp) fun x _ => by
      rw [Real.norm_of_nonneg (gaussianPDFReal_nonneg _ _ _)]
      simpa using gaussianPDFReal_le 0 1 x
  rw [Real.volume_real_Ioc_of_le hab] at h
  linarith [le_abs_self (∫ x in Ioc a b, gaussianPDFReal 0 1 x), Real.norm_eq_abs
    (∫ x in Ioc a b, gaussianPDFReal 0 1 x)]

end Esseen
end QOU.Observations.QCltEsseenSharp

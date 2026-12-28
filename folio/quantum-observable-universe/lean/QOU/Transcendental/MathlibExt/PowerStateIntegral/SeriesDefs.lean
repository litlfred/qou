import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.NormQLt
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `PowerStateIntegral`: the series of residues, definitions

The kernel at `s − m b` is the kernel at `s` times `Xᵐ` times a product `resCoef`. The sum over `m` is `resSer`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

open QOU.QCalculus.GaroufalidisWheelerSlash (e)

noncomputable section

/-- `∏_{j = 1}^m (−z)ᵃ qʲᵃ/(1 − qʲ z)³`. -/
def resCoef (a : ℕ) (q z : ℂ) (m : ℕ) : ℂ :=
  ∏ j ∈ Finset.range m, ((-z) ^ a * q ^ ((j + 1) * a) / (1 - q ^ (j + 1) * z) ^ 3)

/-- The series `∑_m Xᵐ ∏_{j = 1}^m (−z)ᵃ qʲᵃ/(1 − qʲ z)³`. -/
def resSer (a : ℕ) (q X z : ℂ) : ℂ := ∑' m, X ^ m * resCoef a q z m

/-- `s³` times the sum of the kernels at `s − m b − n b⁻¹`. -/
def resFun (A D : ℕ) (b ζ s : ℂ) : ℂ :=
  powNumer A D b ζ s * resSer D (e (b ^ 2)) (e (-(ζ * b))) (e (-(s * b))) *
    resSer A (e (-1 / b ^ 2)) (e (-(ζ * b⁻¹))) (e (s * b⁻¹))

end

end Complex.Faddeev

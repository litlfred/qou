import QOU.Transcendental.MathlibExt.FaddeevStateEquation.StateKernelAdd
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The shift of the integrand

One step of the chain in `FigureEightResurgence.lean`.

The shift equation of the kernel at `ζ = 0`, solved for the kernel at the smaller argument.

Archimedean step: T3 kernel_shift
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The shift of the integrand by `1/b`**, with the factor written on the side of the smaller argument. -/
theorem kernel_shift {b w : ℂ} (hb : 0 < b.re) (hw : exp (2 * Real.pi * I * b⁻¹ * w) ≠ 1) :
    Complex.Faddeev.stateKernel b 0 w * exp (-(2 * Real.pi * I * b⁻¹) * w) =
      -(Complex.Faddeev.stateKernel b 0 (w + b⁻¹) / (1 - exp (2 * Real.pi * I * b⁻¹ * w)) ^ 2) := by
  have h := Complex.Faddeev.stateKernel_add (ζ := 0) hb (Or.inr rfl) hw
  have e1 : Complex.Faddeev.stateKernel b (0 + b⁻¹) w =
      Complex.Faddeev.stateKernel b 0 w * exp (2 * Real.pi * I * b⁻¹ * w) := by
    simp [Complex.Faddeev.stateKernel]
  have e2 : Complex.Faddeev.stateKernel b (0 - b⁻¹) w =
      Complex.Faddeev.stateKernel b 0 w * (exp (2 * Real.pi * I * b⁻¹ * w))⁻¹ := by
    simp [Complex.Faddeev.stateKernel, ← exp_neg]
  rw [e1, e2, mul_zero, zero_mul, exp_zero] at h
  rw [neg_mul, exp_neg, h]
  have x0 := exp_ne_zero (2 * Real.pi * I * b⁻¹ * w)
  generalize exp (2 * Real.pi * I * b⁻¹ * w) = X at *
  have x1 : 1 - X ≠ 0 := sub_ne_zero.2 (Ne.symm hw)
  field_simp; ring

end QOU.QCalculus.FigureEightResurgence

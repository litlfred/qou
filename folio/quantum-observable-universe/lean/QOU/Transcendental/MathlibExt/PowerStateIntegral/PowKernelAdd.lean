import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAddInv

/-!
# The shift of the integrand

One step of `PowerStateIntegral.lean`.

From the shift equation of `extension`. Only a power of one exponential changes in the Gaussian.

Archimedean step: T3 powKernel_add
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The shift of the kernel in `w` by `b` or `b⁻¹`. -/
theorem powKernel_add {A D : ℕ} (hAD : A + D = 3) {b β ζ w : ℂ} (hb : 0 < b.re) (hβ : β = b ∨ β = b⁻¹)
    (hw : exp (2 * Real.pi * I * β * w) ≠ 1) :
    powKernel A D b ζ (w + β) = (-1) ^ A * exp (2 * Real.pi * I * ζ * β) *
      ((exp (2 * Real.pi * I * β * w))⁻¹ ^ A * (1 - exp (2 * Real.pi * I * β * w)) ^ 3) * powKernel A D b ζ w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hE : ∀ c : ℂ, expMul c w = exp (2 * Real.pi * I * c * w) := fun c => by
    unfold expMul; congr 1; ring
  have h1 : extension b (w + β) = (1 - exp (2 * Real.pi * I * β * w)) * extension b w := by
    rcases hβ with rfl | rfl
    · rw [extension_add hb (by rw [hE]; exact sub_ne_zero.2 hw.symm), hE]
    · rw [extension_add_inv hb (by rw [hE]; exact sub_ne_zero.2 hw.symm), hE]
  have hQ : β ^ 2 - (b + b⁻¹) * β = -1 := by
    rcases hβ with rfl | rfl <;> field_simp <;> ring
  have h2 : exp (-(A * (Real.pi * I * ((w + β) ^ 2 - (b + b⁻¹) * (w + β))))) =
      (-1) ^ A * (exp (2 * Real.pi * I * β * w))⁻¹ ^ A *
        exp (-(A * (Real.pi * I * (w ^ 2 - (b + b⁻¹) * w)))) := by
    have e : -(A * (Real.pi * I * ((w + β) ^ 2 - (b + b⁻¹) * (w + β)))) = A * (Real.pi * I) +
        A * (-(2 * Real.pi * I * β * w)) + -(A * (Real.pi * I * (w ^ 2 - (b + b⁻¹) * w))) := by
      linear_combination -(A * (Real.pi * I)) * hQ
    rw [e, exp_add, exp_add, exp_nat_mul, exp_nat_mul, exp_pi_mul_I, exp_neg (2 * Real.pi * I * β * w)]
  have h3 : exp (2 * Real.pi * I * ζ * (w + β)) =
      exp (2 * Real.pi * I * ζ * β) * exp (2 * Real.pi * I * ζ * w) := by
    rw [← exp_add]; congr 1; ring
  unfold powKernel
  rw [h1, h2, h3, mul_pow, hAD]
  ring

end Complex.Faddeev

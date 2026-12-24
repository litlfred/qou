import QOU.Transcendental.MathlibExt.FaddeevStateEquation.Defs

/-!
# `FaddeevStateEquation`, step 1 of 3: `stateKernel_add`

One archimedean step per module; the overview is in `FaddeevStateEquation.lean`.

Archimedean step: T2 stateKernel_add
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- The shift of the kernel in `w`, from the shift equation of `extension`. -/
theorem stateKernel_add {b β ζ w : ℂ} (hb : 0 < b.re) (hβ : β = b ∨ β = b⁻¹)
    (hw : exp (2 * Real.pi * I * β * w) ≠ 1) :
    stateKernel b ζ (w + β) = -exp (2 * Real.pi * I * ζ * β) *
      (stateKernel b (ζ + β) w + stateKernel b (ζ - β) w - 2 * stateKernel b ζ w) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hE : ∀ c : ℂ, expMul c w = exp (2 * Real.pi * I * c * w) := fun c => by
    unfold expMul; congr 1; ring
  have h1 : extension b (w + β) = (1 - exp (2 * Real.pi * I * β * w)) * extension b w := by
    rcases hβ with rfl | rfl
    · rw [extension_add hb (by rw [hE]; exact sub_ne_zero.2 hw.symm), hE]
    · rw [extension_add_inv hb (by rw [hE]; exact sub_ne_zero.2 hw.symm), hE]
  have hQ : β ^ 2 - (b + b⁻¹) * β = -1 := by
    rcases hβ with rfl | rfl <;> field_simp <;> ring
  have h2 : exp (-(Real.pi * I * ((w + β) ^ 2 - (b + b⁻¹) * (w + β)))) =
      -(exp (2 * Real.pi * I * β * w))⁻¹ * exp (-(Real.pi * I * (w ^ 2 - (b + b⁻¹) * w))) := by
    have e : -(Real.pi * I * ((w + β) ^ 2 - (b + b⁻¹) * (w + β))) = Real.pi * I +
        -(2 * Real.pi * I * β * w) + -(Real.pi * I * (w ^ 2 - (b + b⁻¹) * w)) := by
      linear_combination -(Real.pi * I) * hQ
    rw [e, exp_add, exp_add, exp_pi_mul_I, exp_neg (2 * Real.pi * I * β * w), neg_one_mul]
  have h3 : exp (2 * Real.pi * I * ζ * (w + β)) =
      exp (2 * Real.pi * I * ζ * β) * exp (2 * Real.pi * I * ζ * w) := by
    rw [← exp_add]; congr 1; ring
  have h4 : exp (2 * Real.pi * I * (ζ + β) * w) =
      exp (2 * Real.pi * I * β * w) * exp (2 * Real.pi * I * ζ * w) := by
    rw [← exp_add]; congr 1; ring
  have h5 : exp (2 * Real.pi * I * (ζ - β) * w) =
      (exp (2 * Real.pi * I * β * w))⁻¹ * exp (2 * Real.pi * I * ζ * w) := by
    rw [← exp_neg, ← exp_add]; congr 1; ring
  have hX := exp_ne_zero (2 * Real.pi * I * β * w)
  unfold stateKernel
  rw [h1, h2, h3, h4, h5]
  field_simp
  ring

end Complex.Faddeev

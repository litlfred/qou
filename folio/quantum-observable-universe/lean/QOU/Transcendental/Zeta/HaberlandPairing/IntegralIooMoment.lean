import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingIntegrableOnRay
import QOU.Transcendental.Zeta.HaberlandPairing.IsLevelOneCuspFormDecaying
import QOU.Transcendental.Zeta.HaberlandPairing.ShiftRay
import QOU.Transcendental.Zeta.HaberlandPairing
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-!
# The inversion `t ↦ 1/t` carries periods near `0` to periods near `∞`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 integral_Ioo_moment
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- The inversion `t ↦ 1/t` carries periods near `0` to periods near `∞`. -/
theorem integral_Ioo_moment (hf : IsLevelOneCuspForm (w + 2) f) {n : ℕ} (hn : n ≤ w) :
    IntegrableOn (fun t : ℝ => f (I * t) * (I * t) ^ n * I) (Ioo 0 1) ∧
    ∫ t in Ioo (0 : ℝ) 1, f (I * t) * (I * t) ^ n * I
      = -(-1) ^ n * ∫ t in Ioi (1 : ℝ), f (I * t) * (I * t) ^ (w - n) * I := by
  have himg : (fun t : ℝ => t⁻¹) '' Ioi 1 = Ioo 0 1 := by
    ext y
    simp only [mem_image, mem_Ioi, mem_Ioo]
    constructor
    · rintro ⟨t, ht, rfl⟩
      exact ⟨by positivity, inv_lt_one_of_one_lt₀ ht⟩
    · rintro ⟨h0, h1⟩
      exact ⟨y⁻¹, (one_lt_inv₀ h0).mpr h1, inv_inv y⟩
  have hder : ∀ t ∈ Ioi (1 : ℝ), HasDerivWithinAt (fun t : ℝ => t⁻¹) (-(t ^ 2)⁻¹) (Ioi 1) t :=
    fun t ht => (hasDerivAt_inv (by have : (1:ℝ) < t := ht; positivity)).hasDerivWithinAt
  have hinj : InjOn (fun t : ℝ => t⁻¹) (Ioi 1) := inv_injective.injOn
  have hkey : EqOn (fun t : ℝ => |-(t ^ 2)⁻¹| • (f (I * (t⁻¹ : ℝ)) * (I * (t⁻¹ : ℝ)) ^ n * I))
      (fun t : ℝ => -(-1) ^ n * (f (I * t) * (I * t) ^ (w - n) * I)) (Ioi 1) := by
    intro t ht
    have ht0 : (0 : ℝ) < t := lt_trans one_pos ht
    have htc : (t : ℂ) ≠ 0 := ofReal_ne_zero.mpr ht0.ne'
    have hi : 0 < (I * (t : ℂ)).im := by simpa using ht0
    have hIt : I * (t : ℂ) ≠ 0 := mul_ne_zero I_ne_zero htc
    have e1 : I * ((t⁻¹ : ℝ) : ℂ) = -1 / (I * t) := by
      push_cast; rw [eq_div_iff hIt]
      calc _ = I * I * ((t : ℂ)⁻¹ * t) := by ring
        _ = -1 := by rw [I_mul_I, inv_mul_cancel₀ htc, mul_one]
    beta_reduce
    rw [e1, hf.2.2.1 _ hi, abs_neg, abs_of_pos (by positivity), real_smul]
    push_cast
    have e2 : ((t : ℂ) ^ 2)⁻¹ * (I * t) ^ 2 = -1 := by
      rw [mul_pow, I_sq]; field_simp
    have e3 : (I * (t : ℂ)) ^ w * (-1 / (I * t)) ^ n = (-1) ^ n * (I * t) ^ (w - n) := by
      rw [div_pow, ← Nat.sub_add_cancel hn, pow_add, Nat.add_sub_cancel]
      field_simp
    calc _ = (((t : ℂ) ^ 2)⁻¹ * (I * t) ^ 2) * ((I * t) ^ w * (-1 / (I * t)) ^ n)
            * f (I * t) * I := by ring
      _ = _ := by rw [e2, e3]; ring
  have hint : IntegrableOn (fun t : ℝ => f (I * t) * (I * t) ^ (w - n) * I) (Ioi 1) := by
    have := ((hf.decaying (w - n)).integrableOn_ray (z := I) (by simp)).mul_const I
    refine (shift_ray _).1.mp (this.congr (Eventually.of_forall fun t => ?_))
    simp only [ofReal_add, ofReal_one]
    rw [show I + (t : ℂ) * I = I * (t + 1) by ring]
  rw [← himg, integrableOn_image_iff_integrableOn_abs_deriv_smul measurableSet_Ioi hder hinj,
    integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi hder hinj,
    integrableOn_congr_fun hkey measurableSet_Ioi, setIntegral_congr_fun measurableSet_Ioi hkey,
    integral_const_mul]
  exact ⟨hint.const_mul _, rfl⟩

end QOU.Transcendental.Zeta.Haberland

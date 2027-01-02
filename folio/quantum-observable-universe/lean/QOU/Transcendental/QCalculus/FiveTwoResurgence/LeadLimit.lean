import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerEq
import QOU.Transcendental.MathlibExt.StateHeight.SaddleLimit
import QOU.Transcendental.MathlibExt.StateHeight.LogOneAddExp
import QOU.Transcendental.QCalculus.FigureEightResurgence.SectorDefs

/-!
# The leading term of the state integral of the mirror image

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 lead_limit
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm csq)
open Complex.StateHeight

/-- **The leading term at the complex saddle point.** With `ξ = 1 + e^{πiz}` one has `ξ³ = ξ − 1` and `3 − 2ξ ≠ 0`, and the square of
the normalised integral of the mirror image tends to `ξ/(3 − 2ξ)`. -/
theorem lead_limit {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G : ℂ → ℂ → ℂ} (hG : IsPower 1 2 G) :
    (1 + exp (Real.pi * I * z)) ^ 3 = (1 + exp (Real.pi * I * z)) - 1 ∧ 3 - 2 * (1 + exp (Real.pi * I * z)) ≠ 0 ∧
      Tendsto (fun t : ℝ => lf G 0 (expo z) (-(t : ℂ)) ^ 2) (𝓝[>] 0)
        (𝓝 ((1 + exp (Real.pi * I * z)) / (3 - 2 * (1 + exp (Real.pi * I * z))))) := by
  have h1 : -1 < z.re := by linarith [h.re1]
  have h2 : z.re < 0 := by linarith [h.re2]
  have hz : |z.re| < 1 := abs_lt.2 ⟨h1, by linarith⟩
  have pi0 : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  obtain ⟨X, hX⟩ : ∃ X, X = exp (Real.pi * I * z) := ⟨_, rfl⟩
  have X0 : X ≠ 0 := by rw [hX]; exact exp_ne_zero _
  have cr := h.crit
  have l := log_one_add_exp hz
  have X1 : 1 + X ≠ 0 := fun e => by
    have : cos (Real.pi * z / 2) = 0 := by
      have k : 2 * cos (Real.pi * z / 2) = exp (-(Real.pi * z / 2) * I) * (1 + X) := by
        rw [two_cos, hX, mul_add, mul_one, ← exp_add, add_comm]; congr 2; ring
      rw [e, mul_zero] at k; simpa using k
    have t := re_tan_neg h1 h2
    rw [tan, this, div_zero, zero_re] at t
    exact lt_irrefl _ t
  have cub : (1 + X) ^ 3 = X := by
    rw [actionDer] at cr
    push_cast at cr
    have : 3 * log (1 + X) = Real.pi * I * z := by rw [hX]; linear_combination 2 * cr + 3 * l
    calc (1 + X) ^ 3 = exp (((3 : ℕ) : ℂ) * log (1 + X)) := by rw [exp_nat_mul, exp_log X1]
      _ = X := by
        rw [show (((3 : ℕ) : ℂ) * log (1 + X) : ℂ) = 3 * log (1 + X) by norm_num, this]; exact hX.symm
  have ad := action_deriv 1 2 0 hz
  obtain ⟨a, ha⟩ : ∃ a : ℂ, a = (((1 : ℕ) : ℂ) + ((2 : ℕ) : ℂ)) / 2 * -(Real.pi / 2 * tan (Real.pi * z / 2)) -
    Real.pi * I * (((1 : ℕ) : ℂ) - ((2 : ℕ) : ℂ)) / 4 := ⟨_, rfl⟩
  rw [← ha] at ad
  have a0 : a ≠ 0 := fun e => by have := ad.2.2 (by norm_num) h2; rw [e] at this; simp at this
  have aX : a * (1 + X) = Real.pi * I / 2 * (2 * X - 1) := by
    have k : tan (Real.pi * z / 2) * (1 + X) = -I * (X - 1) := by
      obtain ⟨E, hE⟩ : ∃ E, E = exp (Real.pi * z / 2 * I) := ⟨_, rfl⟩
      have E0 : E ≠ 0 := by rw [hE]; exact exp_ne_zero _
      have XE : X = E ^ 2 := by rw [hX, hE, ← exp_nat_mul]; congr 1; push_cast; ring
      have s : 1 + E ^ 2 ≠ 0 := by rw [← XE]; exact X1
      have em : exp (-(Real.pi * z / 2) * I) = E⁻¹ := by rw [hE, ← exp_neg]; congr 1; ring
      rw [tan, sin, cos, em, ← hE, XE]
      have s' : E + E⁻¹ ≠ 0 := by
        have : E + E⁻¹ = (1 + E ^ 2) / E := by field_simp; ring
        rw [this]; exact div_ne_zero s E0
      rw [div_mul_eq_mul_div, div_eq_iff (div_ne_zero s' two_ne_zero)]
      field_simp
      ring
    rw [ha]; push_cast; linear_combination (-(3 * Real.pi / 4) : ℂ) * k
  have den : 3 - 2 * (1 + X) ≠ 0 := fun e => a0 (by
    have : a * (1 + X) = 0 := by rw [aX]; linear_combination (-(Real.pi * I / 2) : ℂ) * e
    exact (mul_eq_zero.1 this).resolve_right X1)
  rw [← hX]
  refine ⟨by rw [cub]; ring, den, ?_⟩
  have lim := saddle_limit (A := 1) (D := 2) (by norm_num) h1 h2 h.crit ad.2.1
  have sq : Tendsto (fun t : ℝ => √t) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (Real.continuous_sqrt.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      rwa [Real.sqrt_zero] at this
    · filter_upwards [self_mem_nhdsWithin] with t ht using Real.sqrt_pos.2 ht
  have cc : Tendsto (fun t : ℝ => exp (-((Real.pi / 4 * (2 + t) : ℝ) : ℂ) * I)) (𝓝[>] 0) (𝓝 (exp (-((Real.pi / 4 * (2 + 0) : ℝ) : ℂ) * I))) :=
    ((by fun_prop : Continuous fun t : ℝ => exp (-((Real.pi / 4 * (2 + t) : ℝ) : ℂ) * I)).tendsto 0).mono_left nhdsWithin_le_nhds
  have F := cc.mul (lim.comp sq)
  have val : exp (-((Real.pi / 4 * (2 + 0) : ℝ) : ℂ) * I) * (Real.pi / (2 * a)) = (1 + X) / (3 - 2 * (1 + X)) := by
    rw [show (-((Real.pi / 4 * (2 + 0) : ℝ) : ℂ) * I : ℂ) = -(Real.pi / 2 * I) by push_cast; ring, exp_neg, exp_pi_div_two_mul_I, inv_I]
    rw [mul_div_assoc', div_eq_div_iff (mul_ne_zero two_ne_zero a0) den]
    linear_combination (-2 : ℂ) * aX
  rw [val] at F
  refine F.congr' ?_
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (zero_lt_one : (0 : ℝ) < 1))] with t ht ht1
  obtain ⟨b, hb⟩ : ∃ b, b = √t := ⟨_, rfl⟩
  have b0 : 0 < b := by rw [hb]; exact Real.sqrt_pos.2 ht
  have b2 : b ^ 2 = t := by rw [hb]; exact Real.sq_sqrt (le_of_lt ht)
  have bc : (b : ℂ) ≠ 0 := by exact_mod_cast b0.ne'
  have cs : csq (-(-(t : ℂ))) = b := by
    rw [neg_neg, csq, hb, Real.sqrt_eq_rpow, ofReal_cpow (le_of_lt ht)]; norm_num
  have h0 : 0 < (1 + b ^ 2 + z.re) / (2 * b) := by
    have : 0 < 1 + b ^ 2 + z.re := by nlinarith [sq_nonneg b]
    positivity
  have ln : G (((0 : ℤ) : ℂ) * (b : ℂ)⁻¹) b = powLine 1 2 ((1 + b ^ 2 + z.re) / (2 * b)) b (((0 : ℝ) : ℂ) / b) := by
    rw [Int.cast_zero, zero_mul, ofReal_zero, zero_div]
    have b1 : b < 1 := by
      have : b ^ 2 < 1 := by rw [b2]; exact ht1
      nlinarith
    refine isPower_eq hG (by simpa using b0) (by rwa [norm_real, Real.norm_of_nonneg b0.le]) h0 ?_
    have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
    have e : (b + b⁻¹) / 2 - (1 + b ^ 2 + z.re) / (2 * b) = -z.re / (2 * b) := by field_simp; ring
    have k : 0 < -z.re / (2 * b) := by apply div_pos <;> linarith
    constructor <;> rw [Q, e, zero_re] <;> push_cast <;> linarith
  simp only [Function.comp, ← hb]
  rw [lf, cs, st, ln, ← b2]
  generalize powLine 1 2 ((1 + b ^ 2 + z.re) / (2 * b)) b (((0 : ℝ) : ℂ) / b) = J
  rw [show ∀ x y u : ℂ, x * (y ^ (1 + 2) * J ^ 2 * u) = J ^ 2 * (x * y ^ 3 * u) by intros; ring, mul_pow, mul_pow,
    show ∀ x y : ℂ, x * J ^ 2 * y = J ^ 2 * (x * y) by intros; ring]
  congr 1
  rw [half, nrm, expo, ← exp_nat_mul, ← exp_nat_mul, ← exp_nat_mul, ← exp_add, ← exp_add, ← exp_add]
  congr 1
  push_cast; field_simp; ring

end QOU.QCalculus.FiveTwoResurgence

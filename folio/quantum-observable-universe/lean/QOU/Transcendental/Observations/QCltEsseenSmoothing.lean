import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance

/-!
# A Gaussian smoothing inequality for finitely supported laws

For atoms `λ/σ` (`λ ∈ Λ`) with weights `w_λ ≥ 0`, `Σ w = 1`, `Σ w (λ/σ)² = 1`, write
`F(a) = Σ_{λ/σ ≤ a} w_λ` (`Fd`), `ψ(t) = Σ w_λ e^{itλ/σ}` (`psi`) and `Φ` for the standard
normal distribution function. This file bounds `sup_a |F(a) − Φ(a)|` by `ψ`, with explicit
constants, by smoothing with `𝒩(0, v)` rather than by Esseen's kernel:

* `gaussianPDFReal_eq_fourier`: `g_{y,v}(x) = (2π)⁻¹ ∫ e^{i(y−x)t} e^{−vt²/2} dt`
  (Mathlib's `fourierIntegral_gaussian`).
* `fs_eq_fourier`, `abs_fs_sub_le`: the smoothed density `f_v` satisfies
  `|f_v(x) − g(x)| ≤ (2π)⁻¹ ∫ |ψ(t)e^{−vt²/2} − e^{−t²/2}| dt` for every `x`.
* `integral_smooth_sub_le`: that integral is at most `2C·J(4) + (2/T²)·J(1/v) + (v/2)·J(1)`,
  `J(s) = ∫ t²e^{−t²/(2s)} = s√(2πs)`, when `|ψ(t) − e^{−t²/2}| ≤ C|t|³e^{−t²/4}` on
  `|t| ≤ T`.
* `abs_Fs_sub_Phi_sub_le`, `Fs_ge`, `Fs_le`, the Chebyshev tails `Fd_neg_le`, `one_sub_Fd_le`,
  `Phi_neg_le`, `one_sub_Phi_le`, and `Phi_sub_le` (`Φ` is `1/2`-Lipschitz).
* **`abs_Fd_sub_Phi_le`**: for `0 < δ < L`, if `|f_v − g| ≤ Δ` then
  `|F(a) − Φ(a)| ≤ δ/2 + 2/(L−δ)² + 2v/δ² + 2LΔ` for every `a`.
* **`abs_Fd_sub_Phi_le_of_charFun`**: if `0 < u`, `u³ ≤ 1/2` and
  `|ψ(t) − e^{−t²/2}| ≤ u⁶|t|³e^{−t²/4}` on `|t| ≤ 1/(4u⁶)`, then `|F(a) − Φ(a)| ≤ 59u²`
  (`v = u⁶`, `δ = u²`, `L = 1/u`).

The constant `59` and the exponent are not optimised: Esseen's smoothing inequality would give
the `C₀¹` rate; this route gives `C₀^{1/3}` (see `QCltEsseenKolmogorov`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal

/-! ## 1. Gaussian facts -/

section Gaussian

/-- **Fourier representation of the Gaussian density.**
`g_{y,v}(x) = (2π)⁻¹ ∫ e^{i(y−x)t} e^{−v t²/2} dt`. -/
theorem gaussianPDFReal_eq_fourier (y x : ℝ) {v : ℝ≥0} (hv : v ≠ 0) :
    (gaussianPDFReal y v x : ℂ) = (2 * π : ℂ)⁻¹ *
      ∫ t : ℝ, cexp (((y - x) * t : ℝ) * I) * (Real.exp (-(v / 2) * t ^ 2) : ℂ) := by
  have hv0 : (0 : ℝ) < v := by positivity
  have hb : 0 < ((v / 2 : ℝ) : ℂ).re := by simp; positivity
  have hF := fourierIntegral_gaussian hb ((y - x : ℝ) : ℂ)
  have hint : (fun t : ℝ => cexp (((y - x) * t : ℝ) * I) * (Real.exp (-(v / 2) * t ^ 2) : ℂ))
      = fun t : ℝ => cexp (I * ((y - x : ℝ) : ℂ) * t) * cexp (-((v / 2 : ℝ) : ℂ) * t ^ 2) := by
    funext t; push_cast; ring_nf
  rw [hint, hF]
  set s := √(2 * π * v) with hs
  have hspos : 0 < s := Real.sqrt_pos.2 (by positivity)
  have hssq : s ^ 2 = 2 * π * v := Real.sq_sqrt (by positivity)
  have hsq : √(π / (v / 2)) = 2 * π / s := by
    rw [show π / (v / 2) = (2 * π / s) ^ 2 by rw [div_pow, hssq]; field_simp]
    exact Real.sqrt_sq (by positivity)
  have hcp : ((π : ℂ) / ((v / 2 : ℝ) : ℂ)) ^ (1 / 2 : ℂ) = ((2 * π / s : ℝ) : ℂ) := by
    rw [← hsq, Real.sqrt_eq_rpow, Complex.ofReal_cpow (by positivity)]
    push_cast; ring_nf
  rw [hcp, gaussianPDFReal]
  push_cast
  rw [← hs]
  have hs0 : (s : ℂ) ≠ 0 := by exact_mod_cast hspos.ne'
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hv' : (v : ℂ) ≠ 0 := by exact_mod_cast hv0.ne'
  field_simp
  congr 1
  ring_nf

/-- The Gaussian distribution function as an integral of its density. -/
theorem gaussianReal_Iic_sub (m : ℝ) {v : ℝ≥0} (hv : v ≠ 0) {a b : ℝ} (hab : a ≤ b) :
    (gaussianReal m v).real (Iic b) - (gaussianReal m v).real (Iic a)
      = ∫ x in Ioc a b, gaussianPDFReal m v x := by
  rw [← measureReal_diff (Iic_subset_Iic.2 hab) measurableSet_Iic, Iic_diff_Iic,
    measureReal_def, gaussianReal_apply_eq_integral _ hv,
    ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Ioc
      fun x _ => gaussianPDFReal_nonneg m v x)]

theorem gaussianPDFReal_le (m : ℝ) (v : ℝ≥0) (x : ℝ) :
    gaussianPDFReal m v x ≤ (√(2 * π * v))⁻¹ := by
  rw [gaussianPDFReal]
  have : Real.exp (-(x - m) ^ 2 / (2 * v)) ≤ 1 := by
    rw [Real.exp_le_one_iff]
    exact div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg (x - m)]) (by positivity)
  calc (√(2 * π * v))⁻¹ * Real.exp (-(x - m) ^ 2 / (2 * v)) ≤ (√(2 * π * v))⁻¹ * 1 :=
        mul_le_mul_of_nonneg_left this (by positivity)
    _ = _ := mul_one _

theorem inv_sqrt_two_pi_le : (√(2 * π * ((1 : ℝ≥0) : ℝ)))⁻¹ ≤ 1 / 2 := by
  rw [NNReal.coe_one, mul_one, inv_eq_one_div]
  apply one_div_le_one_div_of_le (by norm_num)
  have h1 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 * π by positivity)
  have h2 := Real.sqrt_nonneg (2 * π)
  nlinarith [Real.two_le_pi]

/-- **The standard normal distribution function is `1/2`-Lipschitz.** -/
theorem Phi_sub_le {a b : ℝ} (hab : a ≤ b) :
    (gaussianReal 0 1).real (Iic b) - (gaussianReal 0 1).real (Iic a) ≤ (b - a) / 2 := by
  rw [gaussianReal_Iic_sub 0 one_ne_zero hab]
  have h := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Ioc a b)
    (f := gaussianPDFReal 0 1) (C := 1 / 2) (by simp) fun x _ => by
      rw [Real.norm_of_nonneg (gaussianPDFReal_nonneg _ _ _)]
      exact (gaussianPDFReal_le 0 1 x).trans inv_sqrt_two_pi_le
  rw [Real.volume_real_Ioc_of_le hab] at h
  linarith [le_abs_self (∫ x in Ioc a b, gaussianPDFReal 0 1 x), Real.norm_eq_abs
    (∫ x in Ioc a b, gaussianPDFReal 0 1 x)]

/-- **Chebyshev for a Gaussian.** `ℙ[|X − m| ≥ c] ≤ v/c²`. -/
theorem gaussianReal_tail (m : ℝ) (v : ℝ≥0) {c : ℝ} (hc : 0 < c) :
    (gaussianReal m v).real {x | c ≤ |x - m|} ≤ v / c ^ 2 := by
  have h := meas_ge_le_variance_div_sq (μ := gaussianReal m v) (X := id)
    (by exact_mod_cast memLp_id_gaussianReal (μ := m) (v := v) 2) hc
  simp only [id, integral_id_gaussianReal, variance_id_gaussianReal] at h
  rw [measureReal_def]
  exact ENNReal.toReal_le_of_le_ofReal (by positivity) h

theorem integrable_sq_mul_exp {s : ℝ} (hs : 0 < s) :
    Integrable (fun t : ℝ => t ^ 2 * Real.exp (-t ^ 2 / (2 * s))) := by
  have h := integrable_rpow_mul_exp_neg_mul_sq (b := 1 / (2 * s)) (by positivity)
    (s := 2) (by norm_num)
  refine h.congr (Filter.Eventually.of_forall fun t => ?_)
  simp only [Real.rpow_two]
  congr 1; congr 1; ring

/-- `∫ t² e^{−t²/(2s)} dt = s·√(2πs)` (the Gaussian second moment). -/
theorem integral_sq_mul_exp {s : ℝ≥0} (hs : s ≠ 0) :
    ∫ t : ℝ, t ^ 2 * Real.exp (-t ^ 2 / (2 * s)) = s * √(2 * π * s) := by
  have hs0 : (0 : ℝ) < s := by positivity
  have h := variance_of_integral_eq_zero (X := id) (μ := gaussianReal 0 s)
    measurable_id.aemeasurable (by simp [integral_id_gaussianReal])
  rw [variance_id_gaussianReal, integral_gaussianReal_eq_integral_smul hs] at h
  simp only [id, gaussianPDFReal, sub_zero, smul_eq_mul] at h
  have e : (fun x : ℝ => (√(2 * π * s))⁻¹ * Real.exp (-x ^ 2 / (2 * s)) * x ^ 2)
      = fun x => (√(2 * π * s))⁻¹ * (x ^ 2 * Real.exp (-x ^ 2 / (2 * s))) := by
    funext x; ring
  rw [e, integral_const_mul] at h
  have hq : 0 < √(2 * π * s) := Real.sqrt_pos.2 (by positivity)
  rw [eq_inv_mul_iff_mul_eq₀ hq.ne'] at h
  linarith

theorem integrable_mul_gauss {g : ℝ → ℂ} (hg : Continuous g) {C : ℝ} (hgC : ∀ t, ‖g t‖ ≤ C)
    {b : ℝ} (hb : 0 < b) : Integrable (fun t : ℝ => g t * (Real.exp (-b * t ^ 2) : ℂ)) := by
  refine Integrable.mono' ((integrable_exp_neg_mul_sq hb).const_mul C)
    (by fun_prop) (Filter.Eventually.of_forall fun t => ?_)
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
  exact mul_le_mul_of_nonneg_right (hgC t) (Real.exp_pos _).le

end Gaussian

/-! ## 2. The frequency integral -/

section Frequency

theorem abs_pow_three_mul_exp_le (t : ℝ) :
    |t| ^ 3 * Real.exp (-t ^ 2 / 4) ≤ 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4))) := by
  have h1 : |t| ≤ 2 * Real.exp (t ^ 2 / 8) := by
    have := Real.add_one_le_exp (t ^ 2 / 8)
    nlinarith [sq_nonneg (|t| / 2 - 1), sq_abs t, abs_nonneg t]
  have h8 : Real.exp (-t ^ 2 / (2 * 4)) * Real.exp (t ^ 2 / 8) = 1 := by
    rw [← Real.exp_add]; ring_nf; exact Real.exp_zero
  have h4 : Real.exp (-t ^ 2 / 4) = Real.exp (-t ^ 2 / (2 * 4)) * Real.exp (-t ^ 2 / (2 * 4)) := by
    rw [← Real.exp_add]; ring_nf
  have hpos := Real.exp_pos (-t ^ 2 / (2 * 4))
  have h3 : |t| ^ 3 = t ^ 2 * |t| := by rw [← sq_abs t]; ring
  rw [h4, h3]
  have : |t| * Real.exp (-t ^ 2 / (2 * 4)) ≤ 2 := by
    calc |t| * Real.exp (-t ^ 2 / (2 * 4))
        ≤ 2 * Real.exp (t ^ 2 / 8) * Real.exp (-t ^ 2 / (2 * 4)) :=
          mul_le_mul_of_nonneg_right h1 hpos.le
      _ = 2 := by rw [mul_assoc, mul_comm (Real.exp _), h8, mul_one]
  have ht2 := sq_nonneg t
  calc t ^ 2 * |t| * (Real.exp (-t ^ 2 / (2 * 4)) * Real.exp (-t ^ 2 / (2 * 4)))
      = t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)) * (|t| * Real.exp (-t ^ 2 / (2 * 4))) := by ring
    _ ≤ t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)) * 2 :=
        mul_le_mul_of_nonneg_left this (by positivity)
    _ = _ := by ring

/-- The integrand bound: near `0` from the hypothesis on `P`, far out from `|P| ≤ 1`,
plus the smoothing defect `e^{−t²/2}(1 − e^{−vt²/2}) ≤ (v/2)t² e^{−t²/2}`. -/
theorem norm_smooth_sub_le {P : ℂ} (hP : ‖P‖ ≤ 1) {v : ℝ} (hv : 0 ≤ v) {C T : ℝ} (hC : 0 ≤ C)
    (hT : 0 < T) (t : ℝ)
    (h : |t| ≤ T → ‖P - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4)) :
    ‖P * (Real.exp (-(v / 2) * t ^ 2) : ℂ) - (Real.exp (-t ^ 2 / 2) : ℂ)‖
      ≤ 2 * C * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)))
        + 2 / T ^ 2 * (t ^ 2 * Real.exp (-(v / 2) * t ^ 2))
        + v / 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 1))) := by
  set a := Real.exp (-(v / 2) * t ^ 2) with ha
  set b := Real.exp (-t ^ 2 / 2) with hb
  have ha0 : 0 < a := Real.exp_pos _
  have ha1 : a ≤ 1 := by
    rw [ha, Real.exp_le_one_iff]; nlinarith [sq_nonneg t]
  have hb0 : 0 < b := Real.exp_pos _
  have hb1 : b ≤ 1 := by rw [hb, Real.exp_le_one_iff]; nlinarith [sq_nonneg t]
  have hsplit : P * (a : ℂ) - (b : ℂ) = (P - b) * a + (b : ℂ) * ((a : ℂ) - 1) := by ring
  rw [hsplit]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, norm_mul, Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg ha0.le,
    Real.norm_of_nonneg hb0.le]
  have hdef : ‖(a : ℂ) - 1‖ ≤ v / 2 * t ^ 2 := by
    rw [show (a : ℂ) - 1 = ((a - 1 : ℝ) : ℂ) by push_cast; ring, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonpos (by linarith)]
    have := Real.add_one_le_exp (-(v / 2) * t ^ 2)
    rw [← ha] at this; linarith
  have hb' : b = Real.exp (-t ^ 2 / (2 * 1)) := by rw [hb, mul_one]
  have h2 : b * ‖(a : ℂ) - 1‖ ≤ v / 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 1))) := by
    rw [← hb']
    calc b * ‖(a : ℂ) - 1‖ ≤ b * (v / 2 * t ^ 2) := mul_le_mul_of_nonneg_left hdef hb0.le
      _ = _ := by ring
  have h1 : ‖P - (b : ℂ)‖ * a ≤ 2 * C * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)))
      + 2 / T ^ 2 * (t ^ 2 * a) := by
    have hA0 : 0 ≤ 2 * C * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4))) := by positivity
    have hB0 : 0 ≤ 2 / T ^ 2 * (t ^ 2 * a) := by positivity
    by_cases htT : |t| ≤ T
    · have := h htT
      have h3 := abs_pow_three_mul_exp_le t
      have : ‖P - (b : ℂ)‖ * a ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := by
        calc ‖P - (b : ℂ)‖ * a ≤ ‖P - (b : ℂ)‖ * 1 :=
              mul_le_mul_of_nonneg_left ha1 (norm_nonneg _)
          _ ≤ _ := by rw [mul_one]; exact this
      nlinarith
    · push_neg at htT
      have hPb : ‖P - (b : ℂ)‖ ≤ 2 := by
        refine (norm_sub_le _ _).trans ?_
        rw [Complex.norm_real, Real.norm_of_nonneg hb0.le]; linarith
      have hT2 : T ^ 2 < t ^ 2 := by
        rw [← sq_abs t]; exact pow_lt_pow_left₀ htT hT.le two_ne_zero
      have : 2 ≤ 2 / T ^ 2 * t ^ 2 := by
        rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]; linarith
      calc ‖P - (b : ℂ)‖ * a ≤ 2 * a := mul_le_mul_of_nonneg_right hPb ha0.le
        _ ≤ 2 / T ^ 2 * t ^ 2 * a := mul_le_mul_of_nonneg_right this ha0.le
        _ ≤ _ := by linarith [show 2 / T ^ 2 * t ^ 2 * a = 2 / T ^ 2 * (t ^ 2 * a) by ring]
  linarith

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

/-- The distribution function of the atoms `λ/σ`. -/
noncomputable def Fd (c : ℝ) : ℝ := ∑ l ∈ Λ, w l * if l / σ ≤ c then 1 else 0

/-- The distribution function of the atoms smoothed by `𝒩(0, v)`. -/
noncomputable def Fs (v : ℝ≥0) (a : ℝ) : ℝ :=
  ∑ l ∈ Λ, w l * (gaussianReal (l / σ) v).real (Iic a)

/-- The density of the smoothed law. -/
noncomputable def fs (v : ℝ≥0) (x : ℝ) : ℝ := ∑ l ∈ Λ, w l * gaussianPDFReal (l / σ) v x

/-- The standard normal distribution function `Φ`. -/
noncomputable def Phi (a : ℝ) : ℝ := (gaussianReal 0 1).real (Iic a)

theorem norm_psi_le (t : ℝ) : ‖psi Λ w σ t‖ ≤ ∑ l ∈ Λ, |w l| := by
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun l _ => ?_)
  rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_eq_abs]

theorem continuous_psi : Continuous (psi Λ w σ) := by
  unfold psi; fun_prop

/-- **Fourier representation of the smoothed density.**
`f_v(x) = (2π)⁻¹ ∫ e^{−ixt} ψ(t) e^{−v t²/2} dt`. -/
theorem fs_eq_fourier {v : ℝ≥0} (hv : v ≠ 0) (x : ℝ) :
    (fs Λ w σ v x : ℂ) = (2 * π : ℂ)⁻¹ * ∫ t : ℝ,
      cexp ((-x * t : ℝ) * I) * (psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ)) := by
  have hv0 : (0 : ℝ) < v / 2 := by positivity
  have hterm : ∀ l, (gaussianPDFReal (l / σ) v x : ℂ) = (2 * π : ℂ)⁻¹ * ∫ t : ℝ,
      cexp ((-x * t : ℝ) * I) * (cexp (((l / σ) * t : ℝ) * I) *
        (Real.exp (-(v / 2) * t ^ 2) : ℂ)) := fun l => by
    rw [gaussianPDFReal_eq_fourier _ _ hv]
    congr 2; funext t
    rw [← mul_assoc, ← Complex.exp_add]
    congr 2; push_cast; ring
  have hint : ∀ l ∈ Λ, Integrable (fun t : ℝ => (w l : ℂ) * (cexp ((-x * t : ℝ) * I) *
      (cexp (((l / σ) * t : ℝ) * I) * (Real.exp (-(v / 2) * t ^ 2) : ℂ)))) := fun l _ => by
    have := integrable_mul_gauss (g := fun t : ℝ => (w l : ℂ) * (cexp ((-x * t : ℝ) * I) *
      cexp (((l / σ) * t : ℝ) * I))) (by fun_prop) (C := |w l|) (fun t => by
        rw [norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_exp_ofReal_mul_I,
          Complex.norm_real, Real.norm_eq_abs]; simp) hv0
    refine this.congr (Filter.Eventually.of_forall fun t => ?_)
    ring
  rw [fs, Complex.ofReal_sum]
  have hfun : (fun t : ℝ => cexp ((-x * t : ℝ) * I) *
      (psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ))) = fun t => ∑ l ∈ Λ,
        (w l : ℂ) * (cexp ((-x * t : ℝ) * I) * (cexp (((l / σ) * t : ℝ) * I) *
          (Real.exp (-(v / 2) * t ^ 2) : ℂ))) := by
    funext t; rw [psi, Finset.sum_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun l _ => by ring
  rw [hfun, integral_finset_sum _ hint, Finset.mul_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [Complex.ofReal_mul, hterm, integral_const_mul]; ring

/-- **Density comparison.** `|f_v(x) − g(x)| ≤ (2π)⁻¹ ∫ |ψ(t)e^{−vt²/2} − e^{−t²/2}| dt`. -/
theorem abs_fs_sub_le {v : ℝ≥0} (hv : v ≠ 0) (x : ℝ) :
    |fs Λ w σ v x - gaussianPDFReal 0 1 x| ≤ (2 * π)⁻¹ * ∫ t : ℝ,
      ‖psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ) - (Real.exp (-t ^ 2 / 2) : ℂ)‖ := by
  have hp : (gaussianPDFReal 0 1 x : ℂ) = (2 * π : ℂ)⁻¹ * ∫ t : ℝ,
      cexp ((-x * t : ℝ) * I) * (Real.exp (-t ^ 2 / 2) : ℂ) := by
    rw [gaussianPDFReal_eq_fourier 0 x one_ne_zero]
    congr 2; funext t
    congr 3
    · ring_nf
    · push_cast; ring
  have hv0 : (0 : ℝ) < v / 2 := by positivity
  have hA : Integrable (fun t : ℝ => cexp ((-x * t : ℝ) * I) *
      (psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ))) := by
    have := integrable_mul_gauss (g := fun t : ℝ => cexp ((-x * t : ℝ) * I) * psi Λ w σ t)
      (by have := continuous_psi Λ w σ; fun_prop) (C := ∑ l ∈ Λ, |w l|) (fun t => by
        rw [norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]; exact norm_psi_le Λ w σ t) hv0
    exact this.congr (Filter.Eventually.of_forall fun t => by simp only; ring)
  have hB : Integrable (fun t : ℝ => cexp ((-x * t : ℝ) * I) * (Real.exp (-t ^ 2 / 2) : ℂ)) := by
    have := integrable_mul_gauss (g := fun t : ℝ => cexp ((-x * t : ℝ) * I))
      (by fun_prop) (C := 1) (fun t => by rw [Complex.norm_exp_ofReal_mul_I]) (b := 1 / 2)
      (by norm_num)
    exact this.congr (Filter.Eventually.of_forall fun t => by
      simp only; congr 3; ring)
  have hc : ((fs Λ w σ v x - gaussianPDFReal 0 1 x : ℝ) : ℂ) = (2 * π : ℂ)⁻¹ * ∫ t : ℝ,
      cexp ((-x * t : ℝ) * I) * (psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ)
        - (Real.exp (-t ^ 2 / 2) : ℂ)) := by
    rw [Complex.ofReal_sub, fs_eq_fourier Λ w σ hv, hp, ← mul_sub, ← integral_sub hA hB]
    congr 2; funext t; ring
  rw [← Real.norm_eq_abs, ← Complex.norm_real, hc, norm_mul]
  have h2pi : ‖(2 * π : ℂ)⁻¹‖ = (2 * π)⁻¹ := by
    rw [norm_inv, show (2 * π : ℂ) = ((2 * π : ℝ) : ℂ) by push_cast; rfl, Complex.norm_real,
      Real.norm_of_nonneg (by positivity)]
  rw [h2pi]
  refine mul_le_mul_of_nonneg_left ((norm_integral_le_integral_norm _).trans_eq ?_)
    (by positivity)
  congr 1; funext t
  rw [norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]

/-- The smoothed distribution function is the integral of the smoothed density. -/
theorem Fs_sub {v : ℝ≥0} (hv : v ≠ 0) {a b : ℝ} (hab : a ≤ b) :
    Fs Λ w σ v b - Fs Λ w σ v a = ∫ x in Ioc a b, fs Λ w σ v x := by
  rw [Fs, Fs, ← Finset.sum_sub_distrib]
  unfold fs
  rw [integral_finset_sum _ fun l _ =>
    ((integrable_gaussianPDFReal _ _).const_mul _).integrableOn]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [← mul_sub, gaussianReal_Iic_sub _ hv hab, integral_const_mul]

/-- **Distribution functions from densities.** If `|f_v − g| ≤ Δ` everywhere, then
`(F_v − Φ)` moves by at most `Δ·(b − a)` between `a ≤ b`. -/
theorem abs_Fs_sub_Phi_sub_le {v : ℝ≥0} (hv : v ≠ 0) {Δ : ℝ}
    (hΔ : ∀ x, |fs Λ w σ v x - gaussianPDFReal 0 1 x| ≤ Δ) {a b : ℝ} (hab : a ≤ b) :
    |(Fs Λ w σ v b - Phi b) - (Fs Λ w σ v a - Phi a)| ≤ Δ * (b - a) := by
  have hI : IntegrableOn (fs Λ w σ v) (Ioc a b) := by
    unfold fs
    exact (integrable_finset_sum _ fun l _ =>
      (integrable_gaussianPDFReal _ _).const_mul _).integrableOn
  have e : (Fs Λ w σ v b - Phi b) - (Fs Λ w σ v a - Phi a)
      = ∫ x in Ioc a b, (fs Λ w σ v x - gaussianPDFReal 0 1 x) := by
    rw [integral_sub hI (integrable_gaussianPDFReal _ _).integrableOn, ← Fs_sub Λ w σ hv hab,
      ← gaussianReal_Iic_sub 0 one_ne_zero hab, Phi, Phi]
    ring
  rw [e, ← Real.norm_eq_abs]
  have := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Ioc a b) (C := Δ)
    (f := fun x => fs Λ w σ v x - gaussianPDFReal 0 1 x) (by simp) fun x _ => by
      rw [Real.norm_eq_abs]; exact hΔ x
  rwa [Real.volume_real_Ioc_of_le hab] at this

theorem gauss_Iic_ge (y a : ℝ) (v : ℝ≥0) {δ : ℝ} (hδ : 0 < δ) :
    (if y ≤ a - δ then 1 else 0) - v / δ ^ 2 ≤ (gaussianReal y v).real (Iic a) := by
  have hq : 0 ≤ (v : ℝ) / δ ^ 2 := by positivity
  split_ifs with h
  · have hsub : Ioi a ⊆ {x | δ ≤ |x - y|} := fun x hx => by
      simp only [mem_Ioi] at hx
      simp only [mem_setOf_eq]; rw [abs_of_nonneg (by linarith)]; linarith
    have ht := (measureReal_mono hsub).trans (gaussianReal_tail y v hδ)
    have hc := measureReal_compl (μ := gaussianReal y v) (measurableSet_Iic (a := a))
    rw [compl_Iic, measureReal_univ_eq_one] at hc
    linarith
  · linarith [measureReal_nonneg (μ := gaussianReal y v) (s := Iic a)]

theorem gauss_Iic_le (y a : ℝ) (v : ℝ≥0) {δ : ℝ} (hδ : 0 < δ) :
    (gaussianReal y v).real (Iic a) ≤ (if y ≤ a + δ then 1 else 0) + v / δ ^ 2 := by
  have hq : 0 ≤ (v : ℝ) / δ ^ 2 := by positivity
  split_ifs with h
  · linarith [measureReal_le_one (μ := gaussianReal y v) (s := Iic a)]
  · push_neg at h
    have hsub : Iic a ⊆ {x | δ ≤ |x - y|} := fun x hx => by
      simp only [mem_Iic] at hx
      simp only [mem_setOf_eq]; rw [abs_of_nonpos (by linarith)]; linarith
    linarith [(measureReal_mono hsub).trans (gaussianReal_tail y v hδ)]

variable {Λ w}

theorem Fs_ge (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1) (v : ℝ≥0) (a : ℝ) {δ : ℝ}
    (hδ : 0 < δ) : Fd Λ w σ (a - δ) - v / δ ^ 2 ≤ Fs Λ w σ v a := by
  have : Fd Λ w σ (a - δ) - v / δ ^ 2
      = ∑ l ∈ Λ, w l * ((if l / σ ≤ a - δ then 1 else 0) - v / δ ^ 2) := by
    rw [Fd]; simp_rw [mul_sub]; rw [Finset.sum_sub_distrib, ← Finset.sum_mul, h1, one_mul]
  rw [this, Fs]
  exact Finset.sum_le_sum fun l hl =>
    mul_le_mul_of_nonneg_left (gauss_Iic_ge _ _ _ hδ) (hw l hl)

theorem Fs_le (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1) (v : ℝ≥0) (a : ℝ) {δ : ℝ}
    (hδ : 0 < δ) : Fs Λ w σ v a ≤ Fd Λ w σ (a + δ) + v / δ ^ 2 := by
  have : Fd Λ w σ (a + δ) + v / δ ^ 2
      = ∑ l ∈ Λ, w l * ((if l / σ ≤ a + δ then 1 else 0) + v / δ ^ 2) := by
    rw [Fd]; simp_rw [mul_add]; rw [Finset.sum_add_distrib, ← Finset.sum_mul, h1, one_mul]
  rw [this, Fs]
  exact Finset.sum_le_sum fun l hl =>
    mul_le_mul_of_nonneg_left (gauss_Iic_le _ _ _ hδ) (hw l hl)

theorem Fd_mono (hw : ∀ l ∈ Λ, 0 ≤ w l) {c c' : ℝ} (hc : c ≤ c') : Fd Λ w σ c ≤ Fd Λ w σ c' :=
  Finset.sum_le_sum fun l hl => mul_le_mul_of_nonneg_left (by
    split_ifs with h h' <;> first | exact absurd (h.trans hc) h' | norm_num) (hw l hl)

theorem Fd_nonneg (hw : ∀ l ∈ Λ, 0 ≤ w l) (c : ℝ) : 0 ≤ Fd Λ w σ c :=
  Finset.sum_nonneg fun l hl => mul_nonneg (hw l hl) (by split_ifs <;> norm_num)

theorem Fd_le_one (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1) (c : ℝ) :
    Fd Λ w σ c ≤ 1 := by
  rw [← h1, Fd]
  exact Finset.sum_le_sum fun l hl => by
    have := hw l hl; split_ifs <;> simp [this]

/-- **Chebyshev for the atoms**, lower tail. -/
theorem Fd_neg_le (hw : ∀ l ∈ Λ, 0 ≤ w l) (h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1) {c : ℝ}
    (hc : 0 < c) : Fd Λ w σ (-c) ≤ 1 / c ^ 2 := by
  have : 1 / c ^ 2 = ∑ l ∈ Λ, w l * ((l / σ) ^ 2 / c ^ 2) := by
    rw [← h2, Finset.sum_div]; simp_rw [mul_div_assoc]
  rw [this, Fd]
  refine Finset.sum_le_sum fun l hl => mul_le_mul_of_nonneg_left ?_ (hw l hl)
  split_ifs with h
  · rw [le_div_iff₀ (by positivity), one_mul]; nlinarith
  · positivity

/-- **Chebyshev for the atoms**, upper tail. -/
theorem one_sub_Fd_le (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1)
    (h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1) {c : ℝ} (hc : 0 < c) :
    1 - Fd Λ w σ c ≤ 1 / c ^ 2 := by
  have : 1 / c ^ 2 = ∑ l ∈ Λ, w l * ((l / σ) ^ 2 / c ^ 2) := by
    rw [← h2, Finset.sum_div]; simp_rw [mul_div_assoc]
  have e : 1 - Fd Λ w σ c = ∑ l ∈ Λ, w l * (1 - if l / σ ≤ c then 1 else 0) := by
    rw [Fd]; simp_rw [mul_sub, mul_one]; rw [Finset.sum_sub_distrib, h1]
  rw [this, e]
  refine Finset.sum_le_sum fun l hl => mul_le_mul_of_nonneg_left ?_ (hw l hl)
  split_ifs with h
  · simp only [sub_self]; positivity
  · push_neg at h
    rw [sub_zero, le_div_iff₀ (by positivity), one_mul]; nlinarith

theorem Phi_mono {a b : ℝ} (hab : a ≤ b) : Phi a ≤ Phi b :=
  measureReal_mono (Iic_subset_Iic.2 hab)

theorem Phi_neg_le {c : ℝ} (hc : 0 < c) : Phi (-c) ≤ 1 / c ^ 2 := by
  have hsub : Iic (-c) ⊆ {x : ℝ | c ≤ |x - 0|} := fun x hx => by
    simp only [mem_Iic] at hx
    simp only [mem_setOf_eq, sub_zero]; rw [abs_of_nonpos (by linarith)]; linarith
  have := (measureReal_mono hsub).trans (gaussianReal_tail 0 1 hc)
  simpa [Phi] using this

theorem one_sub_Phi_le {c : ℝ} (hc : 0 < c) : 1 - Phi c ≤ 1 / c ^ 2 := by
  have hsub : Ioi c ⊆ {x : ℝ | c ≤ |x - 0|} := fun x hx => by
    simp only [mem_Ioi] at hx
    simp only [mem_setOf_eq, sub_zero]; rw [abs_of_nonneg (by linarith)]; linarith
  have ht := (measureReal_mono hsub).trans (gaussianReal_tail 0 1 hc)
  have hc' := measureReal_compl (μ := gaussianReal 0 1) (measurableSet_Iic (a := c))
  rw [compl_Iic, measureReal_univ_eq_one] at hc'
  rw [Phi]; simp only [NNReal.coe_one] at ht; linarith

theorem Fs_nonneg (hw : ∀ l ∈ Λ, 0 ≤ w l) (v : ℝ≥0) (a : ℝ) : 0 ≤ Fs Λ w σ v a :=
  Finset.sum_nonneg fun l hl => mul_nonneg (hw l hl) measureReal_nonneg

/-- **The smoothing inequality for a finitely supported law.** Assume `w ≥ 0`, `Σ w = 1`,
`Σ w (λ/σ)² = 1`, and `|f_v − g| ≤ Δ` for the `𝒩(0, v)`-smoothed density. Then for
`0 < δ < L` and every `a`,
`|F(a) − Φ(a)| ≤ δ/2 + 2/(L−δ)² + 2v/δ² + 2LΔ`. -/
theorem abs_Fd_sub_Phi_le (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1)
    (h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1) {v : ℝ≥0} (hv : v ≠ 0) {δ L Δ : ℝ} (hδ : 0 < δ)
    (hδL : δ < L) (hΔ : ∀ x, |fs Λ w σ v x - gaussianPDFReal 0 1 x| ≤ Δ) (a : ℝ) :
    |Fd Λ w σ a - Phi a| ≤ δ / 2 + 2 / (L - δ) ^ 2 + 2 * (v / δ ^ 2) + 2 * L * Δ := by
  set q := (v : ℝ) / δ ^ 2 with hq
  set c := L - δ with hcdef
  have hc : 0 < c := by rw [hcdef]; linarith
  have hq0 : 0 ≤ q := by positivity
  have hΔ0 : 0 ≤ Δ := (abs_nonneg _).trans (hΔ 0)
  have hL : 0 < L := by linarith
  have hc2 : 1 / L ^ 2 ≤ 1 / c ^ 2 :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ hc.le (by linarith) 2)
  have hc0 : 0 ≤ 1 / c ^ 2 := by positivity
  have hPhi0 : ∀ x, 0 ≤ Phi x := fun x => measureReal_nonneg
  have hPhi1 : ∀ x, Phi x ≤ 1 := fun x => measureReal_le_one
  -- the smoothed functions are close on `[-L, L]`
  have hE : ∀ b, -L ≤ b → b ≤ L →
      |Fs Λ w σ v b - Phi b| ≤ 2 / c ^ 2 + q + 2 * L * Δ := fun b hb1 hb2 => by
    have hm := abs_Fs_sub_Phi_sub_le Λ w σ hv hΔ hb1
    have hup : Fs Λ w σ v (-L) ≤ 1 / c ^ 2 + q := by
      have := Fs_le σ hw h1 v (-L) hδ
      rw [show -L + δ = -c by rw [hcdef]; ring] at this
      linarith [Fd_neg_le σ hw h2 hc]
    have hlo := Fs_nonneg σ hw v (-L)
    have hP := Phi_neg_le (c := L) hL
    have hP0 := hPhi0 (-L)
    have hY : |Fs Λ w σ v (-L) - Phi (-L)| ≤ 2 / c ^ 2 + q := by
      have h21 : 2 / c ^ 2 = 2 * (1 / c ^ 2) := by ring
      rw [abs_le]; constructor <;> linarith
    have hX : Δ * (b - -L) ≤ 2 * L * Δ := by nlinarith
    calc |Fs Λ w σ v b - Phi b|
        = |((Fs Λ w σ v b - Phi b) - (Fs Λ w σ v (-L) - Phi (-L)))
            + (Fs Λ w σ v (-L) - Phi (-L))| := by ring_nf
      _ ≤ |(Fs Λ w σ v b - Phi b) - (Fs Λ w σ v (-L) - Phi (-L))|
            + |Fs Λ w σ v (-L) - Phi (-L)| := abs_add_le _ _
      _ ≤ 2 / c ^ 2 + q + 2 * L * Δ := by linarith
  have hfin : 1 / c ^ 2 ≤ δ / 2 + 2 / (L - δ) ^ 2 + 2 * (v / δ ^ 2) + 2 * L * Δ := by
    rw [← hcdef, ← hq]
    have : 0 ≤ 2 * L * Δ := by positivity
    have : 1 / c ^ 2 ≤ 2 / c ^ 2 := by
      rw [div_le_div_iff_of_pos_right (by positivity)]; norm_num
    linarith
  rcases lt_or_ge c a with hac | hac
  · -- right tail
    have h1' := one_sub_Phi_le hc
    have h2' := one_sub_Fd_le σ hw h1 h2 hc
    have hm1 := Phi_mono hac.le
    have hm2 := Fd_mono σ hw hac.le
    have hF1 := Fd_le_one σ hw h1 a
    refine (abs_le.2 ⟨?_, ?_⟩).trans hfin <;> linarith [hPhi1 a]
  rcases lt_or_ge a (-c) with hac' | hac'
  · -- left tail
    have h1' := Phi_neg_le hc
    have h2' := Fd_neg_le σ hw h2 hc
    have hm1 := Phi_mono hac'.le
    have hm2 := Fd_mono σ hw hac'.le
    have hF0 := Fd_nonneg σ hw a
    refine (abs_le.2 ⟨?_, ?_⟩).trans hfin <;> linarith [hPhi0 a]
  -- middle
  have hEp := hE (a + δ) (by rw [hcdef] at hac'; linarith) (by rw [hcdef] at hac; linarith)
  have hEm := hE (a - δ) (by rw [hcdef] at hac'; linarith) (by rw [hcdef] at hac; linarith)
  have hup := Fs_ge σ hw h1 v (a + δ) hδ
  rw [add_sub_cancel_right] at hup
  have hdn := Fs_le σ hw h1 v (a - δ) hδ
  rw [sub_add_cancel] at hdn
  have hP1 := Phi_sub_le (show a ≤ a + δ by linarith)
  have hP2 := Phi_sub_le (show a - δ ≤ a by linarith)
  rw [abs_le] at hEp hEm
  change |Fd Λ w σ a - Phi a| ≤ δ / 2 + 2 / c ^ 2 + 2 * q + 2 * L * Δ
  rw [abs_le]; constructor
  · have : Phi a - δ / 2 ≤ Phi (a - δ) := by
      simp only [Phi] at hP2 ⊢; linarith
    simp only [Phi] at *; linarith
  · simp only [Phi] at *; linarith

/-- **Kolmogorov bound from a characteristic-function bound, explicit constants.** Let
`w ≥ 0`, `Σ w = 1`, `Σ w (λ/σ)² = 1` and `0 < u`, `u³ ≤ 1/2`. If
`|ψ(t) − e^{−t²/2}| ≤ u⁶ |t|³ e^{−t²/4}` for `|t| ≤ 1/(4u⁶)`, then
`sup_a |F(a) − Φ(a)| ≤ 59 u²`. (Smoothing variance `u⁶`, shift `u²`, window `1/u`.) -/
theorem abs_Fd_sub_Phi_le_of_charFun (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1)
    (h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1) {u : ℝ} (hu0 : 0 < u) (hu : u ^ 3 ≤ 1 / 2)
    (hψ : ∀ t : ℝ, |t| ≤ 1 / (4 * u ^ 6) →
      ‖psi Λ w σ t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ u ^ 6 * |t| ^ 3 * Real.exp (-t ^ 2 / 4))
    (a : ℝ) : |Fd Λ w σ a - Phi a| ≤ 59 * u ^ 2 := by
  have hu1 : u ≤ 1 := by
    by_contra h; push_neg at h
    have : 1 < u ^ 3 := one_lt_pow₀ h (by norm_num)
    linarith
  set v : ℝ≥0 := (u ^ 6).toNNReal with hvdef
  have hvc : (v : ℝ) = u ^ 6 := Real.coe_toNNReal _ (by positivity)
  have hv : v ≠ 0 := by
    intro h; have := congrArg (fun x : ℝ≥0 => (x : ℝ)) h
    simp only [hvc, NNReal.coe_zero] at this
    exact absurd this (by positivity)
  set r := √(2 * π) with hr
  have hr0 : 0 < r := Real.sqrt_pos.2 (by positivity)
  have hr2 : r ^ 2 = 2 * π := Real.sq_sqrt (by positivity)
  have hr2' : 2 ≤ r := by nlinarith [Real.two_le_pi]
  have hT : (0 : ℝ) < 1 / (4 * u ^ 6) := by positivity
  set Δ := (2 * π)⁻¹ * (2 * u ^ 6 * (4 * √(2 * π * 4))
    + 2 / (1 / (4 * u ^ 6)) ^ 2 * ((v : ℝ)⁻¹ * √(2 * π * (v : ℝ)⁻¹))
    + v / 2 * (1 * √(2 * π * 1))) with hΔdef
  have hP1 : ∀ t, ‖psi Λ w σ t‖ ≤ 1 := fun t => by
    have := norm_psi_le Λ w σ t
    rwa [Finset.sum_congr rfl fun l hl => abs_of_nonneg (hw l hl), h1] at this
  have hΔ : ∀ x, |fs Λ w σ v x - gaussianPDFReal 0 1 x| ≤ Δ := fun x =>
    (abs_fs_sub_le Λ w σ hv x).trans (mul_le_mul_of_nonneg_left
      (integral_smooth_sub_le (continuous_psi Λ w σ) hP1 hv (by positivity) hT hψ)
      (by positivity))
  have hδL : u ^ 2 < 1 / u := by
    rw [lt_div_iff₀ hu0]; nlinarith
  have hmain := abs_Fd_sub_Phi_le σ hw h1 h2 hv (by positivity : 0 < u ^ 2) hδL hΔ a
  refine hmain.trans ?_
  -- arithmetic
  have hs4 : √(2 * π * 4) = 2 * r := by
    rw [show 2 * π * 4 = (2 * r) ^ 2 by rw [mul_pow, hr2]; ring]
    exact Real.sqrt_sq (by positivity)
  have hsv : √(2 * π * (v : ℝ)⁻¹) = r / u ^ 3 := by
    rw [hvc, show 2 * π * (u ^ 6)⁻¹ = (r / u ^ 3) ^ 2 by rw [div_pow, hr2]; field_simp]
    exact Real.sqrt_sq (by positivity)
  have hs1 : √(2 * π * 1) = r := by rw [mul_one]
  have hΔe : Δ = (16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2) / r := by
    rw [hΔdef, hs4, hsv, hs1, hvc, ← hr2]
    field_simp
    ring
  have hLd : 1 / (2 * u) ≤ 1 / u - u ^ 2 := by
    rw [div_sub' (by positivity), div_le_div_iff₀ (by positivity) hu0]; nlinarith
  have hsq : 2 / (1 / u - u ^ 2) ^ 2 ≤ 8 * u ^ 2 := by
    have h0 : 0 < 1 / (2 * u) := by positivity
    have : (1 / (2 * u)) ^ 2 ≤ (1 / u - u ^ 2) ^ 2 := pow_le_pow_left₀ h0.le hLd 2
    calc 2 / (1 / u - u ^ 2) ^ 2 ≤ 2 / (1 / (2 * u)) ^ 2 :=
          div_le_div_of_nonneg_left (by norm_num) (by positivity) this
      _ = 8 * u ^ 2 := by field_simp; ring
  have hq : 2 * ((v : ℝ) / (u ^ 2) ^ 2) = 2 * u ^ 2 := by rw [hvc]; field_simp
  have hLΔ : 2 * (1 / u) * Δ ≤ 16 * u ^ 5 + 32 * u ^ 2 + u ^ 5 / 2 := by
    rw [hΔe]
    have hnum : 0 ≤ 16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2 := by positivity
    calc 2 * (1 / u) * ((16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2) / r)
        = (2 / r) * ((16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2) / u) := by field_simp
      _ ≤ 1 * ((16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2) / u) := by
          gcongr; rw [div_le_one hr0]; exact hr2'
      _ = 16 * u ^ 5 + 32 * u ^ 2 + u ^ 5 / 2 := by field_simp
  have hu5 : u ^ 5 ≤ u ^ 2 := pow_le_pow_of_le_one hu0.le hu1 (by norm_num)
  rw [hq]
  nlinarith

end Atomic

end QOU.Observations.QCltEsseenSmoothing

import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Flat.HasDerivAtMoebius

/-!
# McSpirit–Rolen, Theorem 1.5: functions that are exponentially small at a cusp: `flat_of_qseries`

A step of `Flat`.

Archimedean step: T2 flat_of_qseries
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- **Values near a cusp in the orbit of `i∞`.** For a `q`-series `g` without constant term,
`(cz + d)^j g(γz)` has the asymptotic series `0` at `-d/c`. -/
theorem flat_of_qseries {b : ℕ → ℂ} (hb : QCoeff b) {g : ℂ → ℂ}
    (hg : ∀ z : ℂ, 0 < z.im → HasSum (fun n : ℕ => b n * exp (2 * π * I * n * z)) (g z))
    {γ : SL2Z} (hc : γ.c ≠ 0) (j : ℤ) (n : ℕ) :
    (fun t : ℝ => ((γ.c : ℂ) * ((-(γ.d / γ.c : ℝ) : ℝ) + I * t) + γ.d) ^ j *
      g (moebius γ ((-(γ.d / γ.c : ℝ) : ℝ) + I * t))) =O[𝓝[>] 0] fun t : ℝ => (t : ℂ) ^ n := by
  obtain ⟨C, hC, hd⟩ := hb.decay hg
  have hcr : (0 : ℝ) < (γ.c : ℝ) ^ 2 := by
    have : (γ.c : ℝ) ≠ 0 := by exact_mod_cast hc
    positivity
  refine isBigO_of_flat (C := |(γ.c : ℝ)| ^ j * C) (ε := 2 * π / (γ.c : ℝ) ^ 2) (by positivity)
    (by positivity) j ?_ n
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Iio_mem_nhds (inv_pos.2 hcr))]
    with t h2 h3
  have h2 : 0 < t := h2
  have h3 : t < ((γ.c : ℝ) ^ 2)⁻¹ := h3
  have hw : (I * t : ℂ) ≠ 0 := by simp [h2.ne']
  have hcC : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
  have e1 : (γ.c : ℂ) * (-(γ.d / γ.c) + I * (t : ℂ)) + γ.d = γ.c * (I * (t : ℂ)) :=
    MathlibExt.MoebiusAtCusp.denom_eq (mul_inv_cancel₀ hcC) _
  have e2 : moebius γ (-(γ.d / γ.c) + I * (t : ℂ)) =
      γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * (I * (t : ℂ))) := by
    have h : (γ.a : ℂ) * γ.d - γ.b * γ.c = 1 := by
      exact_mod_cast MathlibExt.SLTwoEntries.det_eq γ
    have h' := MathlibExt.MoebiusAtCusp.value_eq h (mul_inv_cancel₀ hcC) (mul_inv_cancel₀ hw)
    rw [moebius, e1, div_eq_mul_inv, mul_inv]
    refine h'.trans ?_
    ring
  have hx : ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) = -((γ.d : ℂ) / γ.c) := by push_cast; rfl
  rw [hx, e1, e2]
  have him : ((γ.a : ℂ) / γ.c - 1 / ((γ.c : ℂ) ^ 2 * (I * t))).im = ((γ.c : ℝ) ^ 2)⁻¹ * t⁻¹ := by
    have e3 : (γ.a : ℂ) / γ.c - 1 / ((γ.c : ℂ) ^ 2 * (I * t)) =
        ((γ.a / γ.c : ℝ) : ℂ) + ((((γ.c : ℝ) ^ 2)⁻¹ * t⁻¹ : ℝ) : ℂ) * I := by
      have hc' : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
      have ht : (t : ℂ) ≠ 0 := by exact_mod_cast h2.ne'
      push_cast; field_simp; ring_nf; simp; ring
    rw [e3, add_im, ofReal_im, zero_add, mul_comm, I_mul_im, ofReal_re]
  have h1 : 1 ≤ ((γ.c : ℝ) ^ 2)⁻¹ * t⁻¹ := by
    rw [← mul_inv, one_le_inv₀ (by positivity)]
    calc (γ.c : ℝ) ^ 2 * t ≤ (γ.c : ℝ) ^ 2 * ((γ.c : ℝ) ^ 2)⁻¹ := by gcongr
      _ = 1 := mul_inv_cancel₀ hcr.ne'
  have h4 := hd _ (by rw [him]; exact h1)
  rw [him] at h4
  have h5 : ‖((γ.c : ℂ) * (I * t)) ^ j‖ = |(γ.c : ℝ)| ^ j * t ^ j := by
    rw [norm_zpow, norm_mul, norm_mul, norm_I, one_mul, Complex.norm_real,
      Real.norm_of_nonneg h2.le, Complex.norm_intCast, mul_zpow]
  rw [norm_mul, h5, Real.rpow_intCast]
  calc _ ≤ |(γ.c : ℝ)| ^ j * t ^ j * (C * Real.exp (-(2 * π * (((γ.c : ℝ) ^ 2)⁻¹ * t⁻¹)))) := by
        gcongr
    _ = _ := by rw [show 2 * π * (((γ.c : ℝ) ^ 2)⁻¹ * t⁻¹) = 2 * π / (γ.c : ℝ) ^ 2 * t⁻¹ by
        rw [div_eq_mul_inv]; ring]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence

import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The BMW parameters of the KZ monodromy and their limits at zero coupling

`q = e^{πiκ}`, `z = q - q⁻¹`, `r = ε e^{πiκ(ε - N)}`, and `δ = 1 + (r⁻¹ - r) / z`, so that
`z δ = z + r⁻¹ - r`. At `κ = 0` the quotient is `0/0`; its limit gives `δ → ε N`.

Archimedean step: T1 `tendsto_loopPar`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open Complex Filter Topology

/-- `q = e^{πiκ}`. -/
noncomputable def qPar (κ : ℂ) : ℂ := Complex.exp (κ * (Real.pi * I))

/-- `z = q - q⁻¹`. -/
noncomputable def zPar (κ : ℂ) : ℂ := qPar κ - (qPar κ)⁻¹

/-- `r = ε e^{πiκ(ε - N)}`. -/
noncomputable def rPar (ε nN κ : ℂ) : ℂ := ε * Complex.exp (κ * (Real.pi * I) * (ε - nN))

/-- `δ = 1 + (r⁻¹ - r) / z`. -/
noncomputable def loopPar (ε nN κ : ℂ) : ℂ := 1 + ((rPar ε nN κ)⁻¹ - rPar ε nN κ) / zPar κ

/-- **The loop parameter tends to `ε N`**, and `z ≠ 0` for small `κ ≠ 0`. -/
theorem tendsto_loopPar {ε nN : ℂ} (hε : ε * ε = 1) :
    Tendsto (loopPar ε nN) (𝓝[≠] 0) (𝓝 (ε * nN)) ∧ ∀ᶠ κ in 𝓝[≠] (0 : ℂ), zPar κ ≠ 0 := by
  have hπ : (2 * (Real.pi * I) : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have hε0 : ε ≠ 0 := left_ne_zero_of_mul_eq_one hε
  have hεi : ε⁻¹ = ε := inv_eq_of_mul_eq_one_left hε
  have hz : HasDerivAt zPar (2 * (Real.pi * I)) 0 := by
    have h := ((hasDerivAt_id (0 : ℂ)).mul_const (Real.pi * I : ℂ)).cexp
    refine (h.sub (h.inv (exp_ne_zero _))).congr_deriv ?_
    simp
    ring
  have hr : HasDerivAt (fun κ => (rPar ε nN κ)⁻¹ - rPar ε nN κ)
      (-2 * ε * (Real.pi * I * (ε - nN))) 0 := by
    have h := (((hasDerivAt_id (0 : ℂ)).mul_const (Real.pi * I : ℂ)).mul_const (ε - nN)).cexp
    have h' := h.const_mul ε
    refine ((h'.inv (mul_ne_zero hε0 (exp_ne_zero _))).sub h').congr_deriv ?_
    simp only [id, zero_mul, exp_zero, mul_one, one_mul, pow_two, hε, div_one]
    ring
  have a := hasDerivAt_iff_tendsto_slope.1 hz
  have b := hasDerivAt_iff_tendsto_slope.1 hr
  have z0 : zPar 0 = 0 := by simp [zPar, qPar]
  have r0 : (rPar ε nN 0)⁻¹ - rPar ε nN 0 = 0 := by simp [rPar, hεi]
  have hz0 : ∀ᶠ κ in 𝓝[≠] (0 : ℂ), zPar κ ≠ 0 := by
    filter_upwards [a.eventually_ne hπ] with κ h h'
    exact h (by rw [slope, h', z0, vsub_self, smul_zero])
  refine ⟨?_, hz0⟩
  have key := (b.div a hπ).const_add 1
  have e : 1 + -2 * ε * (Real.pi * I * (ε - nN)) / (2 * (Real.pi * I)) = ε * nN := by
    rw [(div_eq_iff hπ).2 (by ring : _ = -(ε * (ε - nN)) * (2 * (Real.pi * I)))]
    linear_combination -hε
  rw [e] at key
  refine key.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with κ hκ
  have hκ : κ ≠ 0 := hκ
  rw [loopPar, Pi.div_apply, slope, slope, z0, r0, vsub_eq_sub, vsub_eq_sub, sub_zero, sub_zero,
    sub_zero, smul_eq_mul, smul_eq_mul, mul_div_mul_left _ _ (inv_ne_zero hκ)]

end QOU.KohnoBCD

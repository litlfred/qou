import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `tendsto_phase`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_phase
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- The global phase: `φ_N e^{−iπNm/8} e^{−iN CS/(2π)} → (−1)^{c+d}`, `m = 4a−c+d`. -/
theorem tendsto_phase (a : ℤ) (c d : ℕ) :
    Tendsto (fun N : ℕ => phi N c d
        * Complex.exp (((-(((4 * a - c + d : ℤ) : ℝ) * N * π / 8) : ℝ) : ℂ) * Complex.I)
        / Complex.exp (((chainCS a c d * N / (2 * π) : ℝ) : ℂ) * Complex.I))
      atTop (𝓝 ((-1) ^ (c + d))) := by
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  by_cases h : c + d = 1
  · have h1 : Tendsto (fun N : ℕ => (((N : ℝ)⁻¹ : ℝ) : ℂ)) atTop (𝓝 0) := by
      have := (Complex.continuous_ofReal.tendsto 0).comp
        (tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop (R := ℝ)))
      rw [Complex.ofReal_zero] at this
      exact this
    have h2 := (h1.const_mul (-(((c : ℂ) - d) * π * Complex.I))).add_const
      (((c : ℂ) - d) * π * Complex.I)
    rw [mul_zero, zero_add] at h2
    have h3 := (Complex.continuous_exp.tendsto _).comp h2
    have hv : Complex.exp (((c : ℂ) - d) * π * Complex.I) = (-1) ^ (c + d) := by
      rcases (by omega : (c = 1 ∧ d = 0) ∨ (c = 0 ∧ d = 1)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · simp
      · simp [Complex.exp_neg]
    rw [hv] at h3
    refine h3.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with N hN
    have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
    simp only [Function.comp, phi, chainCS, if_pos h]
    rw [← Complex.exp_add, ← Complex.exp_sub]
    congr 1
    push_cast
    field_simp
    ring
  · refine tendsto_const_nhds.congr fun N => ?_
    simp only [phi, chainCS, if_neg h]
    rw [mul_div_assoc, ← Complex.exp_sub]
    have e1 : (((-(((4 * a - c + d : ℤ) : ℝ) * N * π / 8) : ℝ) : ℂ) * Complex.I
        - (((((-4 * a - 7 * c + 7 * d) / 8 * (2 * π ^ 2)) * N / (2 * π) : ℝ)) : ℂ) * Complex.I)
        = ((((N : ℤ) * ((c : ℤ) - d)) : ℤ) : ℂ) * (π * Complex.I) := by
      push_cast; field_simp; ring
    rw [e1, Complex.exp_int_mul, Complex.exp_pi_mul_I, ← zpow_add₀ (by norm_num)]
    have e2 : ((N : ℤ) - 1) * ((c : ℤ) - d) + (N : ℤ) * ((c : ℤ) - d)
        = ((c + d : ℕ) : ℤ) + 2 * (((N : ℤ) - 1) * ((c : ℤ) - d) - d) := by push_cast; ring
    rw [e2, zpow_add₀ (by norm_num), zpow_mul, show (-1 : ℂ) ^ (2 : ℤ) = 1 by norm_num,
      one_zpow, mul_one, zpow_natCast]

end QOU.Knot.WhiteheadChain

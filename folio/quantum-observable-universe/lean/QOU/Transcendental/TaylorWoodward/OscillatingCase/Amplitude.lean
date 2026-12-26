/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.SymbolAtEq

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `amplitude`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

/-! ### The theorem -/

/-- replacing the amplitude by its limit -/
theorem amplitude {l : Filter ℕ} {v g φ : ℕ → ℝ} {G : ℝ} (hG : 0 < G) (hg : Tendsto g l (𝓝 G))
    (h : Tendsto (fun k => √√(g k) * v k - Real.cos (φ k)) l (𝓝 0)) :
    Tendsto (fun k => 2 * Real.pi * v k - 2 * Real.pi * Real.cos (φ k) / √√G) l (𝓝 0) := by
  have c : Tendsto (fun k => √√(g k)) l (𝓝 √√G) :=
    (Real.continuous_sqrt.tendsto _).comp ((Real.continuous_sqrt.tendsto _).comp hg)
  have G' := Real.sqrt_pos.2 (Real.sqrt_pos.2 hG)
  have ci := c.inv₀ G'.ne'
  have a := ci.mul h
  have b : Tendsto (fun k => (√√(g k))⁻¹ - (√√G)⁻¹) l (𝓝 0) := by simpa using ci.sub_const (√√G)⁻¹
  have b' : Tendsto (fun k => ((√√(g k))⁻¹ - (√√G)⁻¹) * Real.cos (φ k)) l (𝓝 0) := by
    refine squeeze_zero_norm (fun k => ?_) (by simpa using b.abs)
    rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs]
    exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _)
  have t := (a.add b').const_mul (2 * Real.pi)
  rw [mul_zero, add_zero, mul_zero] at t
  refine t.congr' ?_
  filter_upwards [c.eventually (lt_mem_nhds G')] with k hk
  have hk' := hk.ne'
  field_simp
  ring

end

end QOU.TaylorWoodward

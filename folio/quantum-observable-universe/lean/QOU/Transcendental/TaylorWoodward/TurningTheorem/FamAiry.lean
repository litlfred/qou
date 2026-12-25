/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.OscAiry

set_option autoImplicit false

/-!
# The value at a turning point: `Fam.airy`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T K : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

/-- **The value at the turning point.** -/
theorem Fam.airy (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ) (K0 : 0 ≤ K) {u : ι → ℕ → ℝ} {N : ι → ℕ} {σ : ℝ} (hσ : 0 < σ)
    (hN : Tendsto (fun i => N i * e i) l (𝓝 σ)) (hσρ : σ < ρ) (hu : ∀ᶠ i in l, Rec (e i) K (a i) (u i) (N i))
    (h0 : Tendsto (fun i => u i (N i) - ampl (a i) (N i * e i) * Real.cos (Ψ i (N i * e i) - Real.pi / 4)) l (𝓝 0))
    (h1 : Tendsto (fun i => u i (N i + 1) - ampl (a i) ((N i + 1 : ℕ) * e i) * Real.cos (Ψ i ((N i + 1 : ℕ) * e i) - Real.pi / 4)) l (𝓝 0)) :
    Tendsto (fun i => √(un e t a₁ i) * u i 0) l (𝓝 (√3 / 2 * (3 ^ (1 / 3 : ℝ) * Real.Gamma (4 / 3)) / √Real.pi)) := by
  have k := H.turning_point osc_airy K0 hσ hN hσρ hu h0 h1 con_tendsto.1 con_tendsto.2
  have e1 : I * exp (-(I * (Real.pi / 4 : ℝ))) * (√Real.pi * rayDir) = I * √Real.pi := by
    have : exp (-(I * (Real.pi / 4 : ℝ))) * rayDir = 1 := by rw [rayDir, ← exp_add]; simp
    linear_combination I * √Real.pi * this
  have e2 : (I * √Real.pi * conj (osc 0) - conj (I * √Real.pi) * osc 0) / -(-(2 * I * Real.pi)) = ((√3 / 2 * (3 ^ (1 / 3 : ℝ) * Real.Gamma (4 / 3)) / √Real.pi : ℝ) : ℂ) := by
    have s0 : osc 0 = sol 0 := by rw [osc, neg_zero]
    have h := re_eq_add_conj (sol 0)
    rw [re_sol_zero] at h
    have pp : ((√Real.pi : ℝ) : ℂ) * (√Real.pi : ℝ) = Real.pi := by rw [← ofReal_mul, Real.mul_self_sqrt Real.pi_pos.le]
    have p0 : ((√Real.pi : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.2 (Real.sqrt_pos.2 Real.pi_pos).ne'
    rw [s0, ofReal_div _ (√Real.pi), h, ← pp, map_mul, conj_I, conj_ofReal, neg_neg]
    have := I_ne_zero
    field_simp
    ring
  rw [e1, e2] at k
  have := (continuous_re.tendsto _).comp k
  simpa [Function.comp_def] using this

end

end QOU.TaylorWoodward.TurningPoint

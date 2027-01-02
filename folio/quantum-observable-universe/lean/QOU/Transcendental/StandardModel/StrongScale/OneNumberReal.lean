/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StrongScaleOneNumber
import QOU.Transcendental.StandardModel.StrongScale.PotentialStrictMono
import QOU.Transcendental.StandardModel.StrongScale.PotentialOnto

/-!
# The strong-coupling anchor is free: the real models at two loops

Instances over `ℝ` of the ring-level statements in `QOU.StandardModel.StrongScaleOneNumber`: the
natural logarithm of a scale, and the exact two-loop running law with any slope and constant. So
the hypotheses there are satisfied, and the bare and the dressed cell give two models of the
two-loop law with different couplings.

Archimedean step: T2 `real_two_models`
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

open QOU.StandardModel QOU.StandardModel.StrongScaleOneNumber

/-- The natural logarithm of a scale. -/
noncomputable def realScaleLog : ScaleLog ℝ where
  lg := Real.log
  lg_mul _ _ hx hy := Real.log_mul hx.ne' hy.ne'
  lg_lt _ _ hx h := Real.log_lt_log hx h

/-- The exact two-loop running law with ratio `r` of its coefficients, slope `b` and convention
constant `c`. -/
noncomputable def twoLoopLaw {r b : ℝ} (hr : 0 < r) (hb : 0 < b) (c : ℝ) : RunningLaw ℝ where
  Φ := qcdTwoLoopPotential r
  b := b
  c := c
  b_pos := hb
  Φ_lt := twoLoopPotential_lt hr
  Φ_onto := twoLoopPotential_onto hr

/-- **Two models at two loops.** For real `q > 1`, `m_p > 0` and every reading `s`, the bare and
the dressed cell both satisfy the premises of the exact two-loop law, and their couplings differ at
every scale above both poles. -/
theorem real_two_models {r b q mp : ℝ} (hr : 0 < r) (hb : 0 < b) (c : ℝ) (h1 : 1 < q)
    (hm : 0 < mp) (s : ℝ) :
    ∃ (mu Lam : ℝ) (u u' : ℝ → ℝ), IsBare q q⁻¹ mp mu ∧ IsDressed q q⁻¹ mp Lam ∧
      Premises realScaleLog (twoLoopLaw hr hb c) q q⁻¹ mp mu s u ∧
      Premises realScaleLog (twoLoopLaw hr hb c) q q⁻¹ mp Lam s u' ∧
      ∀ μ, 0 < μ → 0 < coord realScaleLog (twoLoopLaw hr hb c) mu s μ →
        0 < coord realScaleLog (twoLoopLaw hr hb c) Lam s μ → u μ ≠ u' μ := by
  have hq : q * q⁻¹ = 1 := mul_inv_cancel₀ (zero_lt_one.trans h1).ne'
  have h3 := (qDim3_pos q q⁻¹).ne'
  have hbare : IsBare q q⁻¹ mp (mp / StrongCouplingBetaCascade.qDim3 q q⁻¹) :=
    div_mul_cancel₀ mp h3
  have hdr : IsDressed q q⁻¹ mp
      ((q ^ 2 + 2) * mp / StrongCouplingBetaCascade.qDim3 q q⁻¹ ^ 2) :=
    div_mul_cancel₀ _ (pow_ne_zero 2 h3)
  obtain ⟨u, u', P, P', h⟩ :=
    two_models realScaleLog (twoLoopLaw hr hb c) hq h1 hm hbare hdr s
  exact ⟨_, _, u, u', hbare, hdr, P, P', h⟩

end QOU.Transcendental.StandardModel

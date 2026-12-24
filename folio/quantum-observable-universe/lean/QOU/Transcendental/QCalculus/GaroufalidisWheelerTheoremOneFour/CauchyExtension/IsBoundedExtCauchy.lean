/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CauchyExtension.AeImNeZero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `IsBoundedExt.cauchy`

A bounded analytic extension across the real points of a disc is given by Cauchy's integral, so it depends continuously and analytically on the parameters.

Archimedean step: T3 `IsBoundedExt.cauchy`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] {G g : E → ℂ → ℂ} {τ₀ : ℂ} {d M : ℝ}

/-- `g x` is a bounded analytic extension of `G x` across the real points of the closed disc. -/
def IsBoundedExt (G g : E → ℂ → ℂ) (τ₀ : ℂ) (d M : ℝ) (x : E) : Prop :=
  DiffContOnCl ℂ (g x) (ball τ₀ d) ∧ (∀ τ ∈ closedBall τ₀ d, ‖g x τ‖ ≤ M) ∧
    ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 → g x τ = G x τ

theorem IsBoundedExt.cauchy {x : E} (h : IsBoundedExt G g τ₀ d M x) {τ : ℂ} (hτ : τ ∈ ball τ₀ d) :
    g x τ = (2 * Real.pi * I)⁻¹ * ∫ θ in (0:ℝ)..2 * Real.pi, deriv (circleMap τ₀ d) θ * ((circleMap τ₀ d θ - τ)⁻¹ * g x (circleMap τ₀ d θ)) := by
  have := h.1.two_pi_i_inv_smul_circleIntegral_sub_inv_smul hτ
  simp only [circleIntegral, smul_eq_mul] at this
  exact this.symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

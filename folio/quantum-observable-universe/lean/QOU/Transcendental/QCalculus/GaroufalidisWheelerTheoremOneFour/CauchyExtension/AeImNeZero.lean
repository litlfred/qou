/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Tactic
import QOU.Transcendental.MathlibExt.OsgoodLemma.DifferentiableAtIntegralOfDominated

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ae_im_ne_zero`

A bounded analytic extension across the real points of a disc is given by Cauchy's integral, so it depends continuously and analytically on the parameters.

Archimedean step: T3 `ae_im_ne_zero`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

/-- almost every point of a circle centred on the real axis is off the real axis -/
theorem ae_im_ne_zero {τ₀ : ℂ} (h0 : τ₀.im = 0) {d : ℝ} (hd : 0 < d) : ∀ᵐ θ : ℝ, (circleMap τ₀ d θ).im ≠ 0 := by
  have : {θ : ℝ | (circleMap τ₀ d θ).im = 0} ⊆ range fun n : ℤ => (n : ℝ) * Real.pi := by
    intro θ hθ
    have : Real.sin θ = 0 := by
      have h : (circleMap τ₀ d θ).im = d * Real.sin θ := by
        simp [circleMap, exp_ofReal_mul_I_im, h0]
      rw [mem_setOf_eq, h] at hθ
      exact (mul_eq_zero.1 hθ).resolve_left hd.ne'
    obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.1 this
    exact ⟨n, hn⟩
  exact ((countable_range _).mono this).ae_notMem _

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Core.BetaPhaseSpaceSymbolic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Exact Closed-Form Tree-Level Neutron Beta-Decay Phase-Space Integral `f₀(cosh η₀)`

Evaluates the rapidity-parametrized tree-level beta-decay phase-space integral
`∫₀^{η₀} cosh t · sinh² t · (cosh η₀ - cosh t)² dt`
(obtained from `∫₁^{W₀} W √(W² - 1) (W₀ - W)² dW` via `W = cosh t`, `W₀ = cosh η₀`)
to its exact elementary closed form
`(sinh η₀ / 60) (2 cosh⁴ η₀ - 9 cosh² η₀ - 8) + (cosh η₀ / 4) η₀`,
reducing all polynomial algebra to `QOU.Core.BetaPhaseSpaceSymbolic`.

Archimedean step: T3 beta_tree_integral_eq_closed

-- Ref: [wilkinson1982] D. H. Wilkinson, Analysis of neutron β-decay, Nucl. Phys. A 377 (1982) 474.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.BetaPhaseSpaceExact

open QOU.Core.BetaPhaseSpaceSymbolic

/-- **Exact tree-level neutron beta-decay phase-space integral in rapidity `η₀` (`W₀ = cosh η₀`):**
`∫ t in 0..η₀, cosh t * sinh t ^ 2 * (cosh η₀ - cosh t) ^ 2 =
  sinh η₀ * (2 * cosh η₀ ^ 4 - 9 * cosh η₀ ^ 2 - 8) / 60 + cosh η₀ * η₀ / 4`. -/
theorem beta_tree_integral_eq_closed (η₀ : ℝ) :
    ∫ t in (0 : ℝ)..η₀,
        Real.cosh t * Real.sinh t ^ 2 * (Real.cosh η₀ - Real.cosh t) ^ 2 =
      Real.sinh η₀ * (2 * Real.cosh η₀ ^ 4 - 9 * Real.cosh η₀ ^ 2 - 8) / 60 +
        Real.cosh η₀ * η₀ / 4 := by
  set W0 : ℝ := Real.cosh η₀
  let F : ℝ → ℝ := fun t => (Real.sinh t * betaTreePoly (Real.cosh t) W0 + 15 * W0 * t) / 60
  have hd : ∀ t ∈ Set.uIcc (0 : ℝ) η₀,
      HasDerivAt F (Real.cosh t * Real.sinh t ^ 2 * (W0 - Real.cosh t) ^ 2) t := by
    intro t _
    have hc : HasDerivAt Real.cosh (Real.sinh t) t := Real.hasDerivAt_cosh t
    have hs : HasDerivAt Real.sinh (Real.cosh t) t := Real.hasDerivAt_sinh t
    have hP : HasDerivAt (fun x => betaTreePoly (Real.cosh x) W0)
        (betaTreePolyDeriv (Real.cosh t) W0 * Real.sinh t) t := by
      unfold betaTreePoly
      have h4 := (hc.pow 4).const_mul (12 : ℝ)
      have h3 := ((hc.pow 3).const_mul (30 : ℝ)).mul_const W0
      have h2 := (hc.pow 2).const_mul (20 * W0 ^ 2 - 4)
      have h1 := hc.const_mul (15 * W0)
      have hsum := (((((h4.sub h3).add h2).add h1).sub_const (20 * W0 ^ 2)).sub_const (8 : ℝ))
      refine hsum.congr_deriv ?_
      unfold betaTreePolyDeriv
      ring
    have hF := ((hs.mul hP).add ((hasDerivAt_id t).const_mul (15 * W0))).div_const (60 : ℝ)
    refine hF.congr_deriv ?_
    have hrap := beta_tree_rapidity_deriv_ring (Real.cosh_sq_sub_sinh_sq t) W0
    linarith
  have hcont : Continuous (fun t : ℝ => Real.cosh t * Real.sinh t ^ 2 * (W0 - Real.cosh t) ^ 2) := by
    fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (hcont.intervalIntegrable _ _)]
  simp only [F, Real.sinh_zero, zero_mul, mul_zero, add_zero, zero_div, sub_zero]
  rw [show Real.cosh η₀ = W0 from rfl, beta_tree_endpoint_ring W0]
  ring

end QOU.Transcendental.Nuclear.BetaPhaseSpaceExact

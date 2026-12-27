/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Core.BetaPhaseSpaceSymbolic

/-!
# Exact Closed-Form First-Order Coulomb Beta-Decay Phase-Space Integral (`O(π α)`)

Evaluates the `O(π α)` Bernoulli-expansion Coulomb integral `∫₁^{W₀} w² (W₀ - w)² dw`
to `(W₀ - 1)³ (W₀² + 3 W₀ + 6) / 30`, delegating all polynomial algebra to
`QOU.Core.BetaPhaseSpaceSymbolic`.

Archimedean step: T3 beta_coulomb1_integral_eq

-- Ref: [wilkinson1982] D. H. Wilkinson, Analysis of neutron β-decay, Nucl. Phys. A 377 (1982) 474.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.BetaCoulomb1Exact

open QOU.Core.BetaPhaseSpaceSymbolic

/-- **Exact `O(π α)` Coulomb beta-decay phase-space integral:**
`∫ w in 1..W₀, w² (W₀ - w)² = (W₀ - 1)³ (W₀² + 3 W₀ + 6) / 30`. -/
theorem beta_coulomb1_integral_eq (W0 : ℝ) :
    ∫ w in (1 : ℝ)..W0, w ^ 2 * (W0 - w) ^ 2 =
      (W0 - 1) ^ 3 * (W0 ^ 2 + 3 * W0 + 6) / 30 := by
  let F : ℝ → ℝ := fun w => betaCoulomb1Poly w W0 / 30
  have hd : ∀ w ∈ Set.uIcc (1 : ℝ) W0, HasDerivAt F (w ^ 2 * (W0 - w) ^ 2) w := by
    intro w _
    have h5 := (hasDerivAt_pow 5 w).const_mul (6 : ℝ)
    have h4 := (hasDerivAt_pow 4 w).const_mul (15 * W0)
    have h3 := (hasDerivAt_pow 3 w).const_mul (10 * W0 ^ 2)
    have hF := ((h5.sub h4).add h3).div_const (30 : ℝ)
    refine hF.congr_deriv ?_
    have halg := beta_coulomb1_antideriv_ring w W0
    unfold betaCoulomb1PolyDeriv at halg
    linarith
  have hcont : Continuous (fun w : ℝ => w ^ 2 * (W0 - w) ^ 2) := by fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (hcont.intervalIntegrable _ _)]
  simp only [F]
  rw [← sub_div, beta_coulomb1_poly_ring W0]

end QOU.Transcendental.Nuclear.BetaCoulomb1Exact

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
# Exact Closed-Form Second-Order Coulomb Beta-Decay Phase-Space Integral (`O((π α)²)`)

Evaluates the rapidity-parametrized `O((π α)²)` Coulomb beta-decay integral
`∫₀^{η₀} cosh³ t · (cosh η₀ - cosh t)² dt`
(obtained from `∫₁^{W₀} (W³ / √(W² - 1)) (W₀ - W)² dW` via `W = cosh t`, `W₀ = cosh η₀`)
to `(sinh η₀ / 60) (2 cosh⁴ η₀ + 11 cosh² η₀ + 32) - (3 cosh η₀ / 4) η₀`,
delegating all polynomial algebra to `QOU.Core.BetaPhaseSpaceSymbolic`.

Archimedean step: T3 beta_coulomb2_integral_eq

-- Ref: [wilkinson1982] D. H. Wilkinson, Analysis of neutron β-decay, Nucl. Phys. A 377 (1982) 474.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.BetaCoulomb2Exact

open QOU.Core.BetaPhaseSpaceSymbolic

/-- **Exact `O((π α)²)` Coulomb beta-decay phase-space integral in rapidity `η₀` (`W₀ = cosh η₀`):**
`∫ t in 0..η₀, cosh t ^ 3 * (cosh η₀ - cosh t) ^ 2 =
  sinh η₀ * (2 * cosh η₀ ^ 4 + 11 * cosh η₀ ^ 2 + 32) / 60 - 3 * cosh η₀ * η₀ / 4`. -/
theorem beta_coulomb2_integral_eq (η₀ : ℝ) :
    ∫ t in (0 : ℝ)..η₀,
        Real.cosh t ^ 3 * (Real.cosh η₀ - Real.cosh t) ^ 2 =
      Real.sinh η₀ * (2 * Real.cosh η₀ ^ 4 + 11 * Real.cosh η₀ ^ 2 + 32) / 60 -
        3 * Real.cosh η₀ * η₀ / 4 := by
  set W0 : ℝ := Real.cosh η₀
  let F : ℝ → ℝ := fun t => (Real.sinh t * betaCoulomb2Poly (Real.cosh t) W0 - 45 * W0 * t) / 60
  have hd : ∀ t ∈ Set.uIcc (0 : ℝ) η₀,
      HasDerivAt F (Real.cosh t ^ 3 * (W0 - Real.cosh t) ^ 2) t := by
    intro t _
    have hc : HasDerivAt Real.cosh (Real.sinh t) t := Real.hasDerivAt_cosh t
    have hs : HasDerivAt Real.sinh (Real.cosh t) t := Real.hasDerivAt_sinh t
    have hQ : HasDerivAt (fun x => betaCoulomb2Poly (Real.cosh x) W0)
        (betaCoulomb2PolyDeriv (Real.cosh t) W0 * Real.sinh t) t := by
      unfold betaCoulomb2Poly
      have h4 := (hc.pow 4).const_mul (12 : ℝ)
      have h3 := ((hc.pow 3).const_mul (30 : ℝ)).mul_const W0
      have h2 := (hc.pow 2).const_mul (20 * W0 ^ 2 + 16)
      have h1 := hc.const_mul (45 * W0)
      have hsum := (((((h4.sub h3).add h2).sub h1).add_const (40 * W0 ^ 2)).add_const (32 : ℝ))
      refine hsum.congr_deriv ?_
      unfold betaCoulomb2PolyDeriv
      ring
    have hF := ((hs.mul hQ).sub ((hasDerivAt_id t).const_mul (45 * W0))).div_const (60 : ℝ)
    refine hF.congr_deriv ?_
    have hrap := beta_coulomb2_rapidity_deriv_ring (Real.cosh_sq_sub_sinh_sq t) W0
    linarith
  have hcont : Continuous (fun t : ℝ => Real.cosh t ^ 3 * (W0 - Real.cosh t) ^ 2) := by
    fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (hcont.intervalIntegrable _ _)]
  simp only [F, Real.sinh_zero, zero_mul, mul_zero, sub_zero, zero_div]
  rw [show Real.cosh η₀ = W0 from rfl, beta_coulomb2_endpoint_ring W0]
  ring

end QOU.Transcendental.Nuclear.BetaCoulomb2Exact

/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.AbsLobTaylorSaddle
import QOU.Transcendental.MathlibExt.TaylorRemainderFour
import QOU.Transcendental.BraidKnotOctonion.LobTaylorFour.HasDerivAtNegTwoCosDivSinCube

/-!
# `Λ` to fourth order, with an explicit `O(|θ−θ₀|⁵)` remainder

Stage 2 of the 4₁ `1/N` cut. `LobTaylorSaddle` stops at second order; the `1/N` correction needs
the cubic and quartic terms in the model. The derivative chain continues
`Λ‴ = 1/sin²`, `Λ⁗ = −2 cos/sin³`, `Λ⁽⁵⁾ = 2(sin² + 3cos²)/sin⁴`, and the Taylor step is
`MathlibExt.abs_taylor_four_le`. At `θ₀ = 5π/6` these are the cotangent-polynomial values of
`QOU.Core.FourOneOneOverNModel` (`1/sin² = 4`, `−2cos/sin³ = 8√3`).

Archimedean step: T3 abs_Lob_taylor_four
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller



/-- **`Λ` to fourth order about any interior point.** With `u = θ − θ₀` and `M` a bound for
`2(sin² + 3cos²)/sin⁴` between the two points,
`|Λ θ − (Λ θ₀ − log(2 sin θ₀) u − cot θ₀ u²/2 + u³/(6 sin²θ₀) − 2cos θ₀ u⁴/(24 sin³θ₀))| ≤ M|u|⁵/120`. -/
theorem abs_Lob_taylor_four {θ θ₀ M : ℝ}
    (hmem : ∀ x ∈ Set.uIcc θ₀ θ, 0 < x ∧ x < π)
    (hM : ∀ x ∈ Set.uIcc θ₀ θ,
      |2 * (Real.sin x ^ 2 + 3 * Real.cos x ^ 2) / Real.sin x ^ 4| ≤ M) :
    |Lob θ - (Lob θ₀ - Real.log (2 * Real.sin θ₀) * (θ - θ₀)
        - (Real.cos θ₀ / Real.sin θ₀) * ((θ - θ₀) ^ 2 / 2)
        + (1 / Real.sin θ₀ ^ 2) * ((θ - θ₀) ^ 3 / 6)
        + (-2 * Real.cos θ₀ / Real.sin θ₀ ^ 3) * ((θ - θ₀) ^ 4 / 24))|
      ≤ M * |θ - θ₀| ^ 5 / 120 := by
  have hsne : ∀ x ∈ Set.uIcc θ₀ θ, Real.sin x ≠ 0 := fun x hx =>
    ne_of_gt (Real.sin_pos_of_pos_of_lt_pi (hmem x hx).1 (hmem x hx).2)
  have hc : ContinuousOn (fun s => 2 * (Real.sin s ^ 2 + 3 * Real.cos s ^ 2) / Real.sin s ^ 4)
      (Set.uIcc θ₀ θ) := by
    intro x hx
    have hnum : Continuous fun s => 2 * (Real.sin s ^ 2 + 3 * Real.cos s ^ 2) := by
      fun_prop
    have hden : Continuous fun s => Real.sin s ^ 4 := by fun_prop
    exact (hnum.continuousAt.div hden.continuousAt
      (pow_ne_zero 4 (hsne x hx))).continuousWithinAt
  have h := MathlibExt.abs_taylor_four_le
    (f := Lob) (f₁ := fun s => -Real.log (2 * Real.sin s))
    (f₂ := fun s => -(Real.cos s / Real.sin s))
    (f₃ := fun s => 1 / Real.sin s ^ 2)
    (f₄ := fun s => -2 * Real.cos s / Real.sin s ^ 3)
    (f₅ := fun s => 2 * (Real.sin s ^ 2 + 3 * Real.cos s ^ 2) / Real.sin s ^ 4)
    (a := θ₀) (b := θ)
    (fun x hx => by obtain ⟨h0, hpi⟩ := hmem x hx; exact hasDerivAt_Lob h0 hpi)
    (fun x hx => by obtain ⟨h0, hpi⟩ := hmem x hx; exact hasDerivAt_Lob_deriv h0 hpi)
    (fun x hx => by obtain ⟨h0, hpi⟩ := hmem x hx; exact hasDerivAt_Lob_deriv2 h0 hpi)
    (fun x hx => hasDerivAt_inv_sin_sq (hsne x hx))
    (fun x hx => hasDerivAt_neg_two_cos_div_sin_cube (hsne x hx))
    hc hM
  have heq : Lob θ₀ + (-Real.log (2 * Real.sin θ₀)) * (θ - θ₀)
        + (-(Real.cos θ₀ / Real.sin θ₀)) * ((θ - θ₀) ^ 2 / 2)
        + (1 / Real.sin θ₀ ^ 2) * ((θ - θ₀) ^ 3 / 6)
        + (-2 * Real.cos θ₀ / Real.sin θ₀ ^ 3) * ((θ - θ₀) ^ 4 / 24)
      = Lob θ₀ - Real.log (2 * Real.sin θ₀) * (θ - θ₀)
        - (Real.cos θ₀ / Real.sin θ₀) * ((θ - θ₀) ^ 2 / 2)
        + (1 / Real.sin θ₀ ^ 2) * ((θ - θ₀) ^ 3 / 6)
        + (-2 * Real.cos θ₀ / Real.sin θ₀ ^ 3) * ((θ - θ₀) ^ 4 / 24) := by ring
  rwa [heq] at h

end QOU.Knot.FigureEightVolume

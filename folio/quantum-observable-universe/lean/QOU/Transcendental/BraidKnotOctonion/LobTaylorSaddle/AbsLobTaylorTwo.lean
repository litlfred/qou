import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.HasDerivAtLobDeriv2
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle

/-!
# `LobTaylorSaddle`, step 3 of 7: `abs_Lob_taylor_two`

Split from `QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_Lob_taylor_two
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 2 — Taylor to second order about any interior point -/

/-- **`Λ` to second order**, with the `O(|θ − θ₀|³)` remainder explicit. -/
theorem abs_Lob_taylor_two {θ θ₀ M : ℝ}
    (hmem : ∀ x ∈ Set.uIcc θ₀ θ, 0 < x ∧ x < π)
    (hM : ∀ x ∈ Set.uIcc θ₀ θ, 1 / Real.sin x ^ 2 ≤ M) :
    |Lob θ - (Lob θ₀ - Real.log (2 * Real.sin θ₀) * (θ - θ₀)
              - (Real.cos θ₀ / Real.sin θ₀) * ((θ - θ₀) ^ 2 / 2))|
      ≤ M * |θ - θ₀| ^ 3 / 6 := by
  have hc : ContinuousOn (fun s => 1 / Real.sin s ^ 2) (Set.uIcc θ₀ θ) := by
    intro x hx
    obtain ⟨h0, hpi⟩ := hmem x hx
    have hs : Real.sin x ≠ 0 := ne_of_gt (Real.sin_pos_of_pos_of_lt_pi h0 hpi)
    exact (continuousAt_const.div (Real.continuous_sin.continuousAt.pow 2)
      (pow_ne_zero 2 hs)).continuousWithinAt
  have habs : ∀ x ∈ Set.uIcc θ₀ θ, |1 / Real.sin x ^ 2| ≤ M := by
    intro x hx
    obtain ⟨h0, hpi⟩ := hmem x hx
    have hs : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi h0 hpi
    rw [abs_of_pos (by positivity)]
    exact hM x hx
  have h := MathlibExt.abs_taylor_two_le
    (f := Lob) (f₁ := fun s => -Real.log (2 * Real.sin s))
    (f₂ := fun s => -(Real.cos s / Real.sin s))
    (f₃ := fun s => 1 / Real.sin s ^ 2) (a := θ₀) (b := θ)
    (fun x hx => by obtain ⟨h0, hpi⟩ := hmem x hx; exact hasDerivAt_Lob h0 hpi)
    (fun x hx => by obtain ⟨h0, hpi⟩ := hmem x hx; exact hasDerivAt_Lob_deriv h0 hpi)
    (fun x hx => by obtain ⟨h0, hpi⟩ := hmem x hx; exact hasDerivAt_Lob_deriv2 h0 hpi)
    hc habs
  have heq : Lob θ₀ + (-Real.log (2 * Real.sin θ₀)) * (θ - θ₀)
        + (-(Real.cos θ₀ / Real.sin θ₀)) * ((θ - θ₀) ^ 2 / 2)
      = Lob θ₀ - Real.log (2 * Real.sin θ₀) * (θ - θ₀)
        - (Real.cos θ₀ / Real.sin θ₀) * ((θ - θ₀) ^ 2 / 2) := by ring
  rwa [heq] at h

end QOU.Knot.FigureEightVolume

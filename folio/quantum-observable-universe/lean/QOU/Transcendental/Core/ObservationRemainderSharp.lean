import QOU.Transcendental.MathlibExt.TaylorRemainderHalf
import Mathlib.Tactic.FieldSimp

/-!
# `prop:observation-energy` with the explicit constant

The increase of `ħ_q` is exact; the first-order remainder of the action is at most `L δ²/2`, with `L` the
Lipschitz constant of the derivative; the classical energy can go either way.

Archimedean step: T3 observation_energy_sharp (through `Real.taylor_remainder_le_half`).
-/

namespace QOU.Transcendental.Core.ObservationRemainderSharp

/-- **`prop:observation-energy`**: the exact increase of `ħ_q`, the action to first order with remainder at
most `L δ²/2`, and a classical energy of either sign. -/
theorem observation_energy_sharp {q δ L : ℝ} {S S' : ℝ → ℝ} (hq : 0 < q) (hδ : 0 < δ)
    (hd : ∀ x ∈ Set.Icc q (q + δ), HasDerivAt S (S' x) x)
    (hl : ∀ x ∈ Set.Icc q (q + δ), |S' x - S' q| ≤ L * (x - q)) :
    ((1 - (q + δ)⁻¹) - (1 - q⁻¹) = δ / (q * (q + δ)) ∧ 0 < δ / (q * (q + δ))) ∧
      |S (q + δ) - S q - δ * S' q| ≤ L * δ ^ 2 / 2 ∧
      (∃ E : ℝ → ℝ, E q < E (q + δ)) ∧ ∃ E : ℝ → ℝ, E (q + δ) < E q := by
  have h : 0 < q + δ := by linarith
  refine ⟨⟨by field_simp; ring, by positivity⟩, Real.taylor_remainder_le_half hδ.le hd hl,
    ⟨id, by simpa using hδ⟩, ⟨fun x => -x, by simpa using hδ⟩⟩

end QOU.Transcendental.Core.ObservationRemainderSharp

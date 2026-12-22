import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne.OffResonanceLimit
import QOU.Transcendental.MassTheory.ArchimedeanLimitUniform
import QOU.Transcendental.MassTheory.DilogPartBOffResonance

/-!
# The archimedean limit of `log Φ_n(x; q)`: the three regimes together

Beans `qou-r9ih`, `qou-icx5`, `qou-03lh`. `Φ_n(x; q) = ∏_{k<n} (1 - x qᵏ)⁻¹`, `q → 1` and
`n |1 - q| → ∞`.

1. `q < 1`, `0 ≤ x < 1`: the limit is `Li₂(x)`, uniformly for `1 - x ≥ η (1 - q)`.
2. `q < 1`, `x > 1`: the limit is `π²/3 - (log x)²/2 - Li₂(1/x)`, uniformly over the `q` with
   `|1 - x qᵏ| ≥ η (1 - q)`.
3. `q > 1`, `0 < x < 1`: with the pole and the phase of each negative factor removed
   (`regLog`), the limit is `Li₂(x) - π²/3`, uniformly over the `q` with
   `|1 - x qᵏ| ≥ η (q - 1)`.
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.QPochhammer

/-- **The dilogarithm limit, in its three regimes.** -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
-- Ref: [faddeev1994] https://doi.org/10.1142/S0217732394002793
theorem dilogarithm_limit {η : ℝ} (hη : 0 < η) :
    (∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q x : ℝ) (n : ℕ),
      1 - δ < q → q < 1 → δ⁻¹ < n * (1 - q) → 0 ≤ x → η * (1 - q) ≤ 1 - x →
        |(1 - q) * Real.log (partialProductLocal q x n) - LiTwo x| < ε) ∧
    (∀ x : ℝ, 1 < x → ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
      1 - δ < q → q < 1 → δ⁻¹ < n * (1 - q) → (∀ k < n, η * (1 - q) ≤ |1 - x * q ^ k|) →
        |(1 - q) * Real.log (partialProductLocal q x n)
          - (Real.pi ^ 2 / 3 - Real.log x ^ 2 / 2 - LiTwo x⁻¹)| < ε) ∧
    (∀ x : ℝ, 0 < x → x < 1 → ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
      1 < q → q < 1 + δ → δ⁻¹ < n * (q - 1) → (∀ k < n, η * (q - 1) ≤ |1 - x * q ^ k|) →
        ‖(1 - q : ℂ) * regLog x q n - ((LiTwo x - Real.pi ^ 2 / 3 : ℝ) : ℂ)‖ < ε) := by
  refine ⟨archimedeanLimit_uniform hη, fun x hx ε hε => ?_,
    fun x hx0 hx1 => regLog_limit hx0 hx1 hη⟩
  obtain ⟨δ, hδ, h⟩ := (offResonanceArchimedeanLimit hx hη).off_resonance_limit ε hε
  refine ⟨δ, hδ, fun q n h1 h2 h3 h4 => ?_⟩
  have := h q n ⟨h1, h2, h3, h4⟩
  rwa [Real.norm_eq_abs, reLiTwoAboveOne] at this

end QOU.Archimedean

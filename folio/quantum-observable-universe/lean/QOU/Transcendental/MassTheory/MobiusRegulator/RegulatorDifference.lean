import QOU.Transcendental.MassTheory.MobiusRegulator.BfhwRegularizationTerm

/-!
# `MobiusRegulator`, step 4 of 7: `regulator_difference`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MobiusRegulator.lean`.

Archimedean step: T2 regulator_difference
-/

open Filter Topology intervalIntegral
namespace QOU.MobiusRegulator

/-! ## (b) Regulator universality -/

/-- **Regulator universality, limit form.**  If `A_ε(γ) − R₁(ε,L) → E₁`,
`A_ε(γ) − R₂(ε,L) → E₂`, and `R₁(ε,L) − R₂(ε,L) → c` as `ε → 0⁺`, then
`E₁ − E₂ = −c`. -/
theorem regulator_difference (A : ℝ → ℝ) (ℓ : ℝ) (R₁ R₂ : ℝ → ℝ → ℝ)
    (c E₁ E₂ : ℝ)
    (hR : Tendsto (fun ε => R₁ ε ℓ - R₂ ε ℓ) (𝓝[>] 0) (𝓝 c))
    (h₁ : Tendsto (fun ε => A ε - R₁ ε ℓ) (𝓝[>] 0) (𝓝 E₁))
    (h₂ : Tendsto (fun ε => A ε - R₂ ε ℓ) (𝓝[>] 0) (𝓝 E₂)) :
    E₁ - E₂ = -c := by
  have hdiff : Tendsto (fun ε => (A ε - R₁ ε ℓ) - (A ε - R₂ ε ℓ)) (𝓝[>] 0)
      (𝓝 (E₁ - E₂)) := h₁.sub h₂
  have hneg : Tendsto (fun ε => (A ε - R₁ ε ℓ) - (A ε - R₂ ε ℓ)) (𝓝[>] 0)
      (𝓝 (-c)) := by
    have := hR.neg
    refine this.congr ?_
    intro ε
    ring
  exact tendsto_nhds_unique hdiff hneg

end QOU.MobiusRegulator

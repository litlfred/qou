/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.ElectricalCollisionSaddle

/-!
# Content-Block Formalisation: `prop:collision-augmented-dirichlet-separation`

Conjunction witness packaging complementary-slackness tie flatness, quadratic Dirichlet separation,
and minimax-vs-average / parallel-cut composition from `ToricConicOpt.ElectricalCollisionSaddle`.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Optimization.CollisionBarrier
open QOU.Optimization.LagrangianCollisionFlow
open ToricConicOpt.ElectricalCollisionSaddle

/-- **Complementary-slackness tie flatness and quadratic Dirichlet separation of confined basins
(`prop:collision-augmented-dirichlet-separation`).** -/
theorem collision_augmented_dirichlet_separation :
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}
       (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (w : ι → K),
      (∀ s, 0 ≤ w s) → (∑ s, w s = 1) →
      (∀ j, 0 ≤ μ j) → (∀ j, 0 ≤ ∑ s, w s * χ s j) →
      dual c χ μ ≤ ∑ s, w s * c s ∧
        (∑ s, w s * c s = dual c χ μ →
          ∀ s₀, 0 < w s₀ → linLagr c χ μ s₀ = dual c χ μ ∧ Active c χ μ s₀)) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {ι : Type*} [DecidableEq ι] {m : ℕ}
       (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K)
       {s_conf : ι} (_hconf : ∀ j, 0 ≤ χ s_conf j)
       (U : Finset ι) (_hU : ∀ u ∈ U, ∃ j, χ u j < 0)
       {ρ : K} (_hρ : rhoMinSeparate c χ μ s_conf U < ρ),
      augHeight c χ μ ρ s_conf = linLagr c χ μ s_conf ∧
        ∀ u ∈ U, augHeight c χ μ ρ s_conf < augHeight c χ μ ρ u) ∧
    (∀ (h : Fin 3 → ℕ) (Confined : Fin 3 → Prop) (h0 : Confined 0) (h2 : Confined 2),
      gap (Adj := twoStepAdj) (h := h) (Confined := Confined) 0 2
        (twoStep_connected h Confined h0 h2) = max (h 1 - h 0) (h 2 - h 0)) ∧
    (∀ {R : Type*} [CommRing R] {E : Type*} [DecidableEq E]
       (C C₁ C₂ : Finset E) (_hdisj : Disjoint C₁ C₂) (c b : E → R) (φ₁ φ₀ : R),
      (∑ e ∈ C, c e * (φ₁ - φ₀) ^ 2 = (∑ e ∈ C, c e) * (φ₁ - φ₀) ^ 2) ∧
        (∑ e ∈ C₁ ∪ C₂, b e = (∑ e ∈ C₁, b e) + (∑ e ∈ C₂, b e))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro K _ _ _ ι _ _ m c χ μ w hw_nn hw_sum hμ_nn hprim
    exact complementary_slackness_ties_fractional_support c χ μ w hw_nn hw_sum hμ_nn hprim
  · intro K _ _ _ ι _ m c χ μ s_conf hconf U hU ρ hρ
    exact augmented_dirichlet_strictly_separates_confined c χ μ hconf U hU hρ
  · exact sequential_gap_eq_max_and_avg_counterexample.{0, 0}.2.1
  · intro R _ E _ C C₁ C₂ hdisj c b φ₁ φ₀
    have hp := parallel_cut_cost_eq_sum C C₁ C₂ hdisj c b φ₁ φ₀
    exact ⟨hp.1, hp.2.2⟩

end QOU.Confinement

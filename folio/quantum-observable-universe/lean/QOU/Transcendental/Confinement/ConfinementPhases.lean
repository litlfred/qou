import QOU.Transcendental.Confinement.PhaseBoundariesFinite
import QOU.Transcendental.Confinement.StabilityIndexPhase

/-!
# Confinement phases: finitely many boundaries, and an analytic stability index

The two items of `prop:confinement-phase-boundaries-semialgebraic`, in one statement.

1. `finite_frontier_strictlyFeasible`: the set of strictly feasible parameters has finitely many
   boundary points in the open generic locus, by the Tarski–Seidenberg theorem.
2. `analyticOnNhd_of_nondegenerate`: on an open set of parameters with non-degenerate, strictly
   complementary optimal pairs, the stability index is analytic, by the analytic implicit function
   theorem. The optimal pair need not be assumed unique.

Archimedean step: T3 `confinement_phases`
-/

open Polynomial Filter Topology

namespace QOU.Confinement

/-- **Finitely many phase boundaries, and an analytic stability index under non-degeneracy.** -/
theorem confinement_phases :
    (∀ {Λ W J : Type} [Finite Λ] [Fintype W] [Finite J] {n : Λ → Type} [∀ l, Fintype (n l)]
      {G : Set ℝ} (_ : IsOpen G) {ρ : ∀ l, W → ℝ → n l → n l → ℝ}
      (N : ∀ l, W → n l → n l → ℝ[X]) (d : ℝ[X]) (_ : ∀ q ∈ G, d.eval q ≠ 0)
      (_ : ∀ q ∈ G, ∀ l w i j, d.eval q * ρ l w q i j = (N l w i j).eval q)
      (e : J → MvPolynomial W ℝ[X]),
      (frontier {q ∈ G | StrictlyFeasible ρ e q} ∩ G).Finite) ∧
    (∀ {E ι : Type} [NormedRing E] [NormedAlgebra ℝ E] [FiniteDimensional ℝ E] [StarRing E]
      [StarModule ℝ E] [Fintype ι] {τ : E → ℝ} (_ : IsPositiveTrace ℝ τ)
      {A : ι → ℝ → E} {m : ι → ℝ → ℝ} {C : ℝ → E} {U : Set ℝ} (_ : IsOpen U)
      (_ : ∀ i q, star (A i q) = A i q) (_ : ∀ q, star (C q) = C q)
      (_ : ∀ i, AnalyticOnNhd ℝ (A i) U) (_ : ∀ i, AnalyticOnNhd ℝ (m i) U)
      (_ : AnalyticOnNhd ℝ C U)
      (_ : ∀ q ∈ U, ∃ (a b : E) (y : ι → ℝ), IsOptimalPair τ (A · q) (m · q) (C q) a y b ∧
        IsNondegenerate τ (A · q) a b)
      {σ : ℝ → ℝ} (_ : ∀ q ∈ U, IsSDPValue τ (A · q) (m · q) (C q) (σ q)),
      AnalyticOnNhd ℝ σ U) :=
  ⟨fun hG _ N d hd hρ e => (finite_frontier_strictlyFeasible hG N d hd hρ e).1,
    fun H _ _ _ _ hU hAs hCs hA hm hC hn _ hv =>
      analyticOnNhd_of_nondegenerate H hU hAs hCs hA hm hC hn hv⟩

end QOU.Confinement

import QOU.Transcendental.Confinement.PhaseBoundariesFinite
import QOU.Transcendental.Confinement.StabilityIndexPhase
import QOU.Transcendental.Confinement.StrictlyFeasibleOpen
import QOU.Transcendental.Confinement.OperatorPositiveTrace
import QOU.Confinement.PiPositiveTrace

/-!
# Confinement phases: finitely many boundaries, and an analytic stability index

The two items of `prop:confinement-phase-boundaries-semialgebraic`, in one statement, with the two
facts that connect them to the confinement program.

1. `finite_frontier_strictlyFeasible`: the set of strictly feasible parameters has finitely many
   boundary points in the open generic locus, by the Tarski–Seidenberg theorem.
2. `isOpen_strictlyFeasible`: when the equations (the normalisation) do not depend on `q` and the
   block entries are continuous on the open locus, the strictly feasible set is open. With item 1,
   it is a finite union of open intervals.
3. `analyticOnNhd_of_nondegenerate`: on an open set of parameters with non-degenerate, strictly
   complementary optimal pairs, the stability index is analytic, by the analytic implicit function
   theorem. The optimal pair need not be assumed unique.
4. `isPositiveTrace_opTrace`, `isPositiveTrace_piTrace`: a finite sum of operator blocks on
   finite-dimensional real inner product spaces, with the adjoint and the sum of the traces, is a
   star algebra with a positive faithful trace, so item 3 applies to the confinement program (in
   orthonormal bases: real matrix blocks with the transpose and the matrix trace).

Archimedean step: T3 `confinement_phases`
-/

open Polynomial Filter Topology

namespace QOU.Confinement

/-- **Finitely many phase boundaries, an open confinement locus, and an analytic stability index
under non-degeneracy, for a sum of matrix blocks.** -/
theorem confinement_phases :
    (∀ {Λ W J : Type} [Finite Λ] [Fintype W] [Finite J] {n : Λ → Type} [∀ l, Fintype (n l)]
      {G : Set ℝ} (_ : IsOpen G) {ρ : ∀ l, W → ℝ → n l → n l → ℝ}
      (N : ∀ l, W → n l → n l → ℝ[X]) (d : ℝ[X]) (_ : ∀ q ∈ G, d.eval q ≠ 0)
      (_ : ∀ q ∈ G, ∀ l w i j, d.eval q * ρ l w q i j = (N l w i j).eval q)
      (e : J → MvPolynomial W ℝ[X]),
      (frontier {q ∈ G | StrictlyFeasible ρ e q} ∩ G).Finite) ∧
    (∀ {Λ W J : Type} [Finite Λ] [Fintype W] {n : Λ → Type} [∀ l, Fintype (n l)]
      {G : Set ℝ} (_ : IsOpen G) {ρ : ∀ l, W → ℝ → n l → n l → ℝ}
      (_ : ∀ l w i j, ContinuousOn (fun q => ρ l w q i j) G) (e : J → MvPolynomial W ℝ),
      IsOpen {q ∈ G | StrictlyFeasible ρ (fun j => MvPolynomial.map Polynomial.C (e j)) q}) ∧
    (∀ {E ι : Type} [NormedRing E] [NormedAlgebra ℝ E] [FiniteDimensional ℝ E] [StarRing E]
      [StarModule ℝ E] [Fintype ι] {τ : E → ℝ} (_ : IsPositiveTrace ℝ τ)
      {A : ι → ℝ → E} {m : ι → ℝ → ℝ} {C : ℝ → E} {U : Set ℝ} (_ : IsOpen U)
      (_ : ∀ i q, star (A i q) = A i q) (_ : ∀ q, star (C q) = C q)
      (_ : ∀ i, AnalyticOnNhd ℝ (A i) U) (_ : ∀ i, AnalyticOnNhd ℝ (m i) U)
      (_ : AnalyticOnNhd ℝ C U)
      (_ : ∀ q ∈ U, ∃ (a b : E) (y : ι → ℝ), IsOptimalPair τ (A · q) (m · q) (C q) a y b ∧
        IsNondegenerate τ (A · q) a b)
      {σ : ℝ → ℝ} (_ : ∀ q ∈ U, IsSDPValue τ (A · q) (m · q) (C q) (σ q)),
      AnalyticOnNhd ℝ σ U) ∧
    (∀ {Λ : Type} [Fintype Λ] {V : Λ → Type} [∀ l, NormedAddCommGroup (V l)]
      [∀ l, InnerProductSpace ℝ (V l)] [∀ l, FiniteDimensional ℝ (V l)],
      IsPositiveTrace ℝ (piTrace fun l => opTrace (V := V l))) :=
  ⟨fun hG _ N d hd hρ e => (finite_frontier_strictlyFeasible hG N d hd hρ e).1,
    fun {_ _ _} _ _ {_} _ {_} hG {_} hρ e => isOpen_strictlyFeasible hG hρ e,
    fun H _ _ _ _ hU hAs hCs hA hm hC hn _ hv =>
      analyticOnNhd_of_nondegenerate H hU hAs hCs hA hm hC hn hv,
    isPositiveTrace_piTrace fun _ => isPositiveTrace_opTrace⟩

end QOU.Confinement

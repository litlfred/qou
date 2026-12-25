import QOU.Confinement.PhaseBoundariesFinite
import QOU.Transcendental.RealAlgebraic.RealLine

/-!
# Finitely many phase boundaries on the real line

The real case of `QOU.Confinement.PhaseBoundariesFinite`: on an open generic locus `G ⊆ ℝ`, the set
of parameters where the confinement program is strictly feasible has finitely many boundary points
in `G`. The companion result, that the stability index is analytic on a non-degenerate phase, is
in `QOU.Transcendental.Confinement.StabilityIndexAnalytic`.

Archimedean step: T3 `finite_frontier_strictlyFeasible`
-/

open Polynomial QOU.RealAlgebraic

namespace QOU.Confinement

/-- **A confined particle has finitely many phase boundaries in the generic locus.** The set `Ω` of
strictly feasible parameters has a finite frontier in `G`, and strict feasibility is constant on
every interval of `G` that avoids a finite set. -/
theorem finite_frontier_strictlyFeasible {Λ W J : Type} [Finite Λ] [Fintype W] [Finite J]
    {n : Λ → Type} [∀ l, Fintype (n l)] {G : Set ℝ} (hG : IsOpen G)
    {ρ : ∀ l, W → ℝ → n l → n l → ℝ}
    (N : ∀ l, W → n l → n l → ℝ[X]) (d : ℝ[X]) (hd : ∀ q ∈ G, d.eval q ≠ 0)
    (hρ : ∀ q ∈ G, ∀ l w i j, d.eval q * ρ l w q i j = (N l w i j).eval q)
    (e : J → MvPolynomial W ℝ[X]) :
    (frontier {q ∈ G | StrictlyFeasible ρ e q} ∩ G).Finite ∧
      ∃ B : Set ℝ, B.Finite ∧ ∀ a ∈ G, ∀ b ∈ G, (∀ x ∈ B, ¬ (min a b ≤ x ∧ x ≤ max a b)) →
        (StrictlyFeasible ρ e a ↔ StrictlyFeasible ρ e b) := by
  refine ⟨?_, exists_finite_phaseBoundaries realLine.out N d hd hρ e⟩
  obtain ⟨S, hS, h⟩ := exists_isDefinable realLine.out N d hd hρ e
  obtain ⟨B, hB, h1, h2⟩ := exists_finite_isOpen_diff hS
  refine hB.subset ?_
  rintro q ⟨hq, hqG⟩
  by_contra hqB
  rw [frontier_eq_closure_inter_closure] at hq
  by_cases hs : S (evalRingHom q) Empty.elim
  · obtain ⟨x, ⟨⟨hx, -⟩, hxG⟩, hx'⟩ := mem_closure_iff.1 hq.2 _ (h1.inter hG) ⟨⟨hs, hqB⟩, hqG⟩
    exact hx' ⟨hxG, (h x hxG).2 hx⟩
  · obtain ⟨x, ⟨hx, -⟩, hxG, hx'⟩ := mem_closure_iff.1 hq.1 _ h2 ⟨hs, hqB⟩
    exact hx ((h x hxG).1 hx')

end QOU.Confinement

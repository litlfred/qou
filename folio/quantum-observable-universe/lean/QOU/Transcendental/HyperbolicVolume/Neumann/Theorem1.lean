import QOU.Transcendental.HyperbolicVolume.Neumann.OfChernSimonsPart
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ChernSimonsFormula

/-!
# Neumann's Theorem 1

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for hyperbolic 3-manifolds*, Theorem 1.

Archimedean step: T3 neumannTheorem1
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **Neumann, Theorem 1.**

Cited result: cspaper#theorem:1 -/
theorem neumannTheorem1 (M : Surgery B) : NeumannTheorem1 M :=
  neumannTheorem1_of M fun _ _ _ hc => by
    obtain ⟨a, h1, h2⟩ := chernSimons_formula B hc
    exact ⟨a, fun M' _ => h1 M', h2⟩

end QOU.HyperbolicVolume.Neumann

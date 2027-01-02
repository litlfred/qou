import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteOfCover
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.LiftIdealTet

/-!
# A complete structure solves the completeness equations

Let the glued simplices without their vertices have a complete hyperbolic structure, in whose charts each
simplex is an ideal tetrahedron with the angles of `p`. The simplices lift to `ℍ³`, and each lift is an ideal
tetrahedron with the same angles (`exists_lift_isIdealTet`). So `completenessEquations_of_cover`
applies.

Archimedean step: T3 completenessEquations_of_completeAtlas
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.FluidDynamics Topology

/-- **The shapes of a complete structure solve the completeness equations.** -/
theorem completenessEquations_of_completeAtlas {n : ℕ} {G : Gluing n} (h : G.WellFormed)
    {p : Fin n × Fin 3 → ℝ} (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi)
    {A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3)}
    (hcover : ∀ x, ∃ e ∈ A, x ∈ e.source) {φ : Fin n → Point (Fin 4) ℝ 2 → H3}
    (hφ : ∀ i, IsIdealTet (fun j => p (i, j)) (φ i))
    (hφA : ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
      ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y))
    (hA : IsCompleteAtlas A) : CompletenessEquations G (shape p) := by
  obtain ⟨q, hq, hqA⟩ := hA
  obtain ⟨ψ, hψ, hqψ⟩ := exists_lift_isIdealTet hcover hφ hφA hq hqA
  exact completenessEquations_of_cover h hp ht hq hψ hqψ

end QOU.HyperbolicVolume.Angled

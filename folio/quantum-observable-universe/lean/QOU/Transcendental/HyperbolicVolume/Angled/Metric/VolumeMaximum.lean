import QOU.Transcendental.HyperbolicVolume.Angled.CriticalComplete
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteOfCover
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CoverOfConditions

/-!
# Futer–Guéritaud, Theorem 1.2

An angle structure on an ideal triangulation is a critical point of the volume exactly when the glued
tetrahedra without their vertices have a complete hyperbolic structure in which each simplex is an ideal
tetrahedron with these angles.

Archimedean step: T3 isCritical_iff_exists_cover

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.FluidDynamics

/-- **Futer–Guéritaud, Theorem 1.2.** Let `p` be an angle structure on a connected gluing `G` of ideal
tetrahedra. Then `p` is a critical point of the volume if and only if there is a covering of the glued
tetrahedra without their vertices by `ℍ³`, whose fibres are orbits of isometries, in which each simplex is
an ideal tetrahedron with the angles given by `p`.
Cited result: angled-survey#theorem:1.2 -/
theorem isCritical_iff_exists_cover {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p) :
    IsCritical G p ↔ ∃ q : H3 → Glue.Space (Glue.ofGluing G) ℝ 2, IsHyperbolicCover q ∧
      ∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3, (∀ i, IsIdealTet (fun j => p (i, j)) (φ i)) ∧
        ∀ i x, q (φ i x) = Glue.pt _ i x := by
  constructor
  · intro hcrit
    obtain ⟨D, rfl, rfl, hC⟩ := (isCritical_iff_complete h hc hr hp).1 hcrit
    exact exists_cover_of_conditions D hC hp
  · rintro ⟨q, hq, φ, hφ, hqφ⟩
    have hH := completenessEquations_of_cover h hp.pos hp.tet hq hφ hqφ
    exact (volumeMaximization n G h hr p hp).2 ⟨edgeEquations_of_completenessEquations h hp hH, hH⟩

end QOU.HyperbolicVolume.Angled

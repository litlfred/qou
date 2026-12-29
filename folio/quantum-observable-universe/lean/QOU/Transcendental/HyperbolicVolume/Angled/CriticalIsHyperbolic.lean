import QOU.Transcendental.HyperbolicVolume.Angled.CriticalComplete
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedSimplicesIsHyperbolic

/-!
# A critical point of the volume makes the glued space hyperbolic

Archimedean step: T3 isHyperbolic_of_isCritical

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.SimplexGluing QOU.Archimedean.IdealPoincareGlobalStep

/-- **A critical point gives a complete hyperbolic structure.** If the volume of the angle
structures of a connected gluing has a critical point, then the glued tetrahedra without their
vertices have a complete hyperbolic structure of finite volume.
Cited result: angled-survey#theorem:1.2 (part; missing: the converse, that the angles of a complete
metric are a critical point; the whole theorem is `isCritical_iff_exists_cover`) -/
theorem isHyperbolic_of_isCritical {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p)
    (hcrit : IsCritical G p) :
    IsHyperbolicOfFiniteVolume (Glue.Space (Glue.ofGluing G) ℝ 2) := by
  obtain ⟨D, rfl, -, hC⟩ := (isCritical_iff_complete h hc hr hp).1 hcrit
  exact gluedSimplices_isHyperbolic D hC

end QOU.HyperbolicVolume.Angled

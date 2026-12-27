import QOU.Transcendental.HyperbolicVolume.Angled.EdgeOfComplete
import QOU.Transcendental.HyperbolicVolume.Angled.GluingEquations
import QOU.Transcendental.HyperbolicVolume.Angled.VolumeMaximization

/-!
# Critical points of the volume are the complete metrics

Futer–Guéritaud, Theorem 1.2, with the metric in place: an angle structure on a connected gluing is
a critical point of the volume exactly when its tetrahedra can be placed in `ℍ³` so that the
hypotheses of Poincaré's theorem hold, including completeness at the cusps.

Archimedean step: T3 isCritical_iff_complete

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare

/-- **Futer–Guéritaud, Theorem 1.2.**
Cited result: angled-survey#theorem:1.2 (part; missing: the complete metric itself, for which
this states the hypotheses of Poincaré's theorem; the whole theorem is `isCritical_iff_exists_cover`) -/
theorem isCritical_iff_complete {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p) :
    IsCritical G p ↔
      ∃ D : PlacedIdealGluing n, D.toGluing = G ∧ D.angleOf = p ∧ D.Conditions := by
  rw [volumeMaximization n G h hr p hp]
  constructor
  · exact fun ⟨hE, hH⟩ => (gluingEquations n G h hc hr p hp hE).2 hH
  · intro hD
    have hH : CompletenessEquations G (shape p) := by
      obtain ⟨D, rfl, rfl, hC⟩ := hD
      exact completenessEquations_of_conditions D hC
    exact ⟨edgeEquations_of_completenessEquations h hp hH, hH⟩

end QOU.HyperbolicVolume.Angled

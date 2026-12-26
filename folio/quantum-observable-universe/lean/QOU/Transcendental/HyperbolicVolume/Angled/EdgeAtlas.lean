import QOU.Transcendental.HyperbolicVolume.Angled.CompleteIffBijective
import QOU.Transcendental.HyperbolicVolume.Angled.PairingOfEquations
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevAtlasIsHyperbolic
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevAtlasTet

/-!
# The edge equations give a hyperbolic structure

Archimedean step: T3 exists_hyperbolicAtlas

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Archimedean.IdealPoincareGlobalStep

/-- **Futer–Guéritaud, Proposition 2.5, with the metric.** If the shapes of an angle structure solve
the edge equations, then the ideal tetrahedra with these angles, placed in `ℍ³` and glued along their
faces, have a hyperbolic structure in whose charts each tetrahedron is its ideal tetrahedron in `ℍ³`.
The structure is complete, that is, its developing map is a bijection to `ℍ³`, exactly when the shapes
solve the completeness equations.
Cited result: angled-survey#proposition:2.5 (part; missing: that the glued ideal tetrahedra are the
glued simplices without their vertices also when the structure is not complete) -/
theorem exists_hyperbolicAtlas {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p)
    (hE : EdgeEquations G (shape p)) :
    ∃ (D : PlacedIdealGluing n) (hC : D.EdgeConditions), D.toGluing = G ∧ D.angleOf = p ∧
      IsHyperbolicAtlas (devAtlas hC) ∧
      (∀ e ∈ devAtlas hC, ∀ (i : Fin n) (x : ClosedTet D i), Quot.mk _ ⟨i, x⟩ ∈ e.source →
        ∃ g : QOU.FluidDynamics.H3 → QOU.FluidDynamics.H3, Isometry g ∧
          ∀ᶠ y in nhds x, e (Quot.mk _ ⟨i, y⟩) = g (vecHomeo.symm y.1)) ∧
      (CompletenessEquations G (shape p) ↔ Function.Bijective (dev D)) := by
  obtain ⟨M, hM⟩ := exists_isPairing h hr hp hE
  obtain ⟨D, rfl, rfl, hC⟩ := edgeConditions_of_pairing h hc hp hM
  exact ⟨D, hC, rfl, rfl, isHyperbolicAtlas_devAtlas hC,
    fun e he i x hx => devAtlas_isometry hC he i x hx, completenessEquations_iff_bijective_dev hC⟩

end QOU.HyperbolicVolume.Angled

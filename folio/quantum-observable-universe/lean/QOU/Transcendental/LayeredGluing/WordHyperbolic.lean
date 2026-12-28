import QOU.Transcendental.HyperbolicVolume.Angled.CriticalStrictMax
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlasVolume
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompletenessCriterion
import QOU.Transcendental.LayeredGluing.WordCritical

/-!
# The layered triangulation of every word in `R` and `L` is hyperbolic

For every cyclic word that contains both letters, the space of the layered triangulation over the sphere with four punctures has a complete hyperbolic
structure of finite volume, in which the tetrahedra are ideal tetrahedra with positive angles. The angles are the unique maximum of the volume among
all angle structures.

This is the theorem of Guéritaud and Futer. The proof follows the source: the maximum of the volume is not on the boundary (`pos_of_isBendMax`), and a
critical point solves the gluing equations. Two steps are proved in another way than in the source: the geometrical lemma, by a recursion with real
numbers (`fan_bound`), and the closing of the labels after one period (`exists_labels`). That the space is the bundle over the circle with this
monodromy is proved in `word_bundle`, and that it is the complement of a closed 3-braid with its axis in `word_braid_axis`.

Archimedean step: T3 `word_hyperbolic`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, Theorem 1.1 and the appendix by D. Futer.
-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.HyperbolicVolume.Angled
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- **Every cyclic word with both letters is hyperbolic**: its layered triangulation has a complete hyperbolic structure of finite volume. The volume of each
tetrahedron is the sum of Lobachevsky's function at its angles, and every other angle structure has a smaller volume. -/
theorem word_hyperbolic {n : ℕ} {w : Fin (n + 1) → Bool} (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    ∃ (p : Fin ((n + 1) * 2) × Fin 3 → ℝ) (A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing
        (layered (finRotate (n + 1)) w)) ℝ 2) H3)) (φ : Fin ((n + 1) * 2) → Point (Fin 4) ℝ 2 → H3),
      IsAngled (layered (finRotate (n + 1)) w) Real.pi p ∧ IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
      (∀ t, IsIdealTet (fun j => p (t, j)) (φ t)) ∧
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
        ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      (∀ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (BlochWignerLobachevsky.Lob (p (t, 0)) +
        BlochWignerLobachevsky.Lob (p (t, 1)) + BlochWignerLobachevsky.Lob (p (t, 2)))) ∧
      ∀ q, IsAngled (layered (finRotate (n + 1)) w) Real.pi q → q ≠ p → volume q < volume p := by
  obtain ⟨W, hp, hcrit⟩ := exists_isCritical hR hL
  haveI : NeZero ((n + 1) * 2) := ⟨by omega⟩
  have hG := layered_wellFormed (σ := finRotate (n + 1)) (w := w)
  have hr := noReversedEdge_of_wellFormed hG
  obtain ⟨hE, hC⟩ := (volumeMaximization _ _ hG hr _ hp).1 hcrit
  obtain ⟨A, hA, ⟨φ, hφ, hφA⟩, hiff⟩ := exists_atlas_complete_iff hG (layered_connected (finRotate_connected n)) hr hp hE
  have hs := fun t => (Fin.sum_univ_three _).symm.trans (hp.tet t)
  exact ⟨_, A, φ, hp, hA, finiteVolume_of_completeAtlas (fun t j => hp.pos t j) hs hA.cover hφ hφA (hiff.2 hC), hφ, hφA,
    fun t => (vol_range_of_isIdealTet (fun j => hp.pos t j) (hs t) (hφ t)).2, fun q hq hne => volume_lt_of_isCritical hp hcrit hq hne⟩

end QOU.Core.LayeredGluing

import QOU.Transcendental.HyperbolicVolume.Angled.CriticalStrictMax
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlasVolume
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompletenessCriterion
import QOU.Transcendental.LayeredGluing.FoldedCritical

/-!
# The layered triangulation of every 2-bridge link is hyperbolic

Put layers of two tetrahedra on each other, one for every pair of letters that follow each other in a word in `R` and `L`, and fold the surface at the
bottom and at the top. If the word contains both letters, then this space has a complete hyperbolic structure of finite volume, in which the
tetrahedra are ideal tetrahedra with positive angles. The angles are the unique maximum of the volume among all angle structures.

This is Futer's theorem on 2-bridge links. That this space is the complement of the 2-bridge link of the word is the construction of Sakuma and Weeks. It is
`folded_complement`.

Archimedean step: T3 `folded_hyperbolic`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer.
-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing QOU.HyperbolicVolume.Angled
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology

/-- **Every 2-bridge word with both letters is hyperbolic**: its layered triangulation, folded at both ends, has a complete hyperbolic structure of finite volume. The volume of each
tetrahedron is the sum of Lobachevsky's function at its angles, and every other angle structure has a smaller volume. -/
theorem folded_hyperbolic {m : ℕ} {w : Fin (m + 1) → Bool} (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    ∃ (p : Fin (m * 2) × Fin 3 → ℝ) (A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing
        (folded w)) ℝ 2) H3)) (φ : Fin (m * 2) → Point (Fin 4) ℝ 2 → H3),
      IsAngled (folded w) Real.pi p ∧ IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
      (∀ t, IsIdealTet (fun j => p (t, j)) (φ t)) ∧
      (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
        ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
      (∀ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (BlochWignerLobachevsky.Lob (p (t, 0)) +
        BlochWignerLobachevsky.Lob (p (t, 1)) + BlochWignerLobachevsky.Lob (p (t, 2)))) ∧
      ∀ q, IsAngled (folded w) Real.pi q → q ≠ p → volume q < volume p := by
  obtain ⟨W, hp, hcrit⟩ := exists_isCritical_folded hR hL
  have hm : m ≠ 0 := by
    rintro rfl
    obtain ⟨i, hi⟩ := hR
    obtain ⟨j, hj⟩ := hL
    rw [show i = j from Fin.ext (by omega), hj] at hi
    exact Bool.false_ne_true hi
  haveI : NeZero (m * 2) := ⟨by omega⟩
  have hG := folded_wellFormed (w := w)
  have hr := noReversedEdge_of_wellFormed hG
  obtain ⟨hE, hC⟩ := (volumeMaximization _ _ hG hr _ hp).1 hcrit
  obtain ⟨A, hA, ⟨φ, hφ, hφA⟩, hiff⟩ := exists_atlas_complete_iff hG folded_connected hr hp hE
  have hs := fun t => (Fin.sum_univ_three _).symm.trans (hp.tet t)
  exact ⟨_, A, φ, hp, hA, finiteVolume_of_completeAtlas (fun t j => hp.pos t j) hs hA.cover hφ hφA (hiff.2 hC), hφ, hφA,
    fun t => (vol_range_of_isIdealTet (fun j => hp.pos t j) (hs t) (hφ t)).2, fun q hq hne => volume_lt_of_isCritical hp hcrit hq hne⟩

end QOU.Core.LayeredGluing

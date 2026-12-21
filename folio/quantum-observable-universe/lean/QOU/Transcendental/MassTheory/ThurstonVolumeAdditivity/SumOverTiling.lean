import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.PlacedTet
import QOU.Transcendental.BraidKnotOctonion.BlochWignerNonneg

/-!
# The volume of `ℍ³/Γ` is the sum of `D` over an ideal tiling

Content sibling of `prop:thurston-volume-additivity`, step 1 of its proof, for a discrete
group `Γ ≤ SL(2, ℂ)` whose fundamental domain is cut into ideal tetrahedra. That a given
knot group has such a fundamental domain is the geometric input, a hypothesis here.

Archimedean step: T3 `quotientVolume_eq_sum_D`
Ref: [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **An ideal tiling of `ℍ³/Γ`**: finitely many placed ideal tetrahedra of shapes `z i` in
the upper half plane that overlap only in null sets and together form a fundamental domain
of `Γ`. This is what a geometric ideal triangulation of `ℍ³/Γ` lifts to. -/
structure IdealTiling (Γ : Subgroup SL2C) (ι : Type*) where
  /-- The isometry placing the `i`-th tetrahedron. -/
  place : ι → SL2C
  /-- The base angle of the `i`-th tetrahedron. -/
  base : ι → ℝ
  /-- The shape parameter of the `i`-th tetrahedron. -/
  shape : ι → ℂ
  shape_im_pos : ∀ i, 0 < (shape i).im
  aedisjoint : Pairwise fun i j => AEDisjoint hypVolume
    (placedTet (place i) (base i) (shape i)) (placedTet (place j) (base j) (shape j))
  isFundamentalDomain :
    IsFundamentalDomain Γ (⋃ i, placedTet (place i) (base i) (shape i)) hypVolume

/-- **Additivity.** `Vol(ℍ³/Γ) = Σᵢ D(zᵢ)` for every ideal tiling of `ℍ³/Γ`. -/
theorem quotientVolume_eq_sum_D (Γ : Subgroup SL2C) [Countable Γ] {ι : Type*} [Fintype ι]
    (T : IdealTiling Γ ι) :
    quotientVolume Γ = ENNReal.ofReal (∑ i, BlochWigner_lob (T.shape i)) := by
  rw [quotientVolume_eq_sum Γ _
      (fun i => (measurableSet_placedTet _ _ _).nullMeasurableSet)
      T.aedisjoint T.isFundamentalDomain,
    ENNReal.ofReal_sum_of_nonneg fun i _ =>
      QOU.Archimedean.BlochWignerNonneg.blochWigner_lob_nonneg (T.shape_im_pos i)]
  exact Finset.sum_congr rfl fun i _ => hypVolume_placedTet _ _ (T.shape_im_pos i)

end QOU.Archimedean.ThurstonVolumeAdditivity

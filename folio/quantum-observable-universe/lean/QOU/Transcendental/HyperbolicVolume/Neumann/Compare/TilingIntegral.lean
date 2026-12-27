import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileInt
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SumOverTiling

/-!
# The signed integrals over the tetrahedra of a tiling

Archimedean step: T3 sum_wint_tiling
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set
open QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Archimedean.ThurstonVolumeAdditivity QOU.Archimedean.IdealPoincare
open _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

theorem placedTet_subset (g : SL2C) (t : ℝ) (z : ℂ) : placedTet g t z ⊆ upperHalfSpace := by
  obtain ⟨g, rfl⟩ := exists_toSL2C g
  rintro _ ⟨q, hq, rfl⟩
  obtain ⟨y, rfl⟩ := exists_coordPt (normalTet_subset t z hq)
  rw [show poincareExt (toSL2C g).1 (coordPt y) = coordPt (smulH g y) from poincareExt_smulH g y]
  exact coordPt_mem _

/-- **The signed integrals over the tetrahedra of an ideal tiling** add up to the integral over their union. -/
theorem sum_wint_tiling {Γ : Subgroup SL2C} {n : ℕ} (T : IdealTiling Γ (Fin n)) {κ : (Fin 3 → ℝ) → ℂ}
    (hi : IntegrableOn κ (⋃ i, placedTet (T.place i) (T.base i) (T.shape i))) :
    ∑ i, wint κ (lift ∘ fun a => .inr (idealOf (stdVertexOf (T.place i) (T.base i) (tetAngle₁ (T.shape i)) (tetAngle₃ (T.shape i)) a))) =
      ∫ p in ⋃ i, placedTet (T.place i) (T.base i) (T.shape i), κ p := by
  have hd : Pairwise fun i j => AEDisjoint volume (placedTet (T.place i) (T.base i) (T.shape i)) (placedTet (T.place j) (T.base j) (T.shape j)) :=
    fun i j hij => by
      have h1 := (withDensity_apply_eq_zero' measurable_hypDensity.aemeasurable).1 (T.aedisjoint hij)
      refine measure_mono_null (fun p hp => (⟨?_, hp⟩ : p ∈ {q | hypDensity q ≠ 0} ∩ _)) h1
      have h2 : (0 : ℝ) < p 2 := placedTet_subset _ _ _ hp.1
      exact (ENNReal.ofReal_pos.2 (by positivity)).ne'
  rw [integral_iUnion_ae (fun i => (measurableSet_placedTet _ _ _).nullMeasurableSet) hd hi, tsum_fintype]
  exact Finset.sum_congr rfl fun i _ => wint_placedTet κ _ _ (T.shape_im_pos i)

end QOU.HyperbolicVolume.Neumann

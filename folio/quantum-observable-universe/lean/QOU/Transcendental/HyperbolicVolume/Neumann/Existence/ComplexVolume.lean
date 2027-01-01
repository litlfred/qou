import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.ComplexVolumeExists
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypVolumeComplEqZero

/-!
# The complex volume exists

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_isComplexVolume
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The complex volume exists** for every group that acts freely on `ℍ³` with a fundamental domain of finite volume. -/
theorem exists_isComplexVolume {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1) : ∃ V, IsComplexVolume Γ V := by
  have hfree' : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1 := fun γ p hp e => Subtype.ext (hfree γ γ.2 p hp e)
  obtain ⟨C⟩ := exists_cuspData h hvol hfree'
  obtain ⟨T⟩ := C.exists_cuspFrame
  obtain ⟨S⟩ := T.exists_frameField h hfree'
  have hU : IsFundamentalDomain Γ (D ∩ upperHalfSpace) hypVolume := by
    have h0 : (D ∩ upperHalfSpace : Set (Fin 3 → ℝ)) =ᵐ[hypVolume] D := by
      filter_upwards [measure_eq_zero_iff_ae_notMem.1 hypVolume_compl_eq_zero] with p hp
      exact propext ⟨fun h1 => h1.1, fun h1 => ⟨h1, not_not.1 hp⟩⟩
    refine ⟨h.nullMeasurableSet.inter measurableSet_upperHalfSpace.nullMeasurableSet, ?_, fun γ δ hγ => (h.aedisjoint hγ).mono
      (smul_set_mono inter_subset_left) (smul_set_mono inter_subset_left)⟩
    filter_upwards [h.ae_covers, measure_eq_zero_iff_ae_notMem.1 hypVolume_compl_eq_zero] with p ⟨γ, hγ⟩ hp
    exact ⟨γ, hγ, (mobiusSMul_mem_iff (γ : SL2C) p).2 (not_not.1 hp)⟩
  obtain ⟨κ, h1, h2⟩ := S.exists_density inter_subset_right hU (ne_top_of_le_ne_top hvol (measure_mono inter_subset_left)) hfree'
  exact ⟨_, S, κ, _, h1, inter_subset_right, hU, h2, rfl⟩

end QOU.HyperbolicVolume.Neumann

import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.MeasurableHypDensity

/-!
# Integrals over subsets of the upper half-space for the hyperbolic volume

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 setIntegral_hypVolume
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The integral of `κ` for `dx dy dt` is the integral of `κ t³` for the hyperbolic volume**, on every subset of the upper half-space. -/
theorem setIntegral_hypVolume (κ : (Fin 3 → ℝ) → ℂ) {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace) :
    (∫ p in D, κ p = ∫ p in D, κ p * (p 2 : ℂ) ^ 3 ∂hypVolume) ∧
      (IntegrableOn κ D ↔ IntegrableOn (fun p => κ p * (p 2 : ℂ) ^ 3) D hypVolume) := by
  have hlt : ∀ᵐ p ∂(volume.restrict D), hypDensity p < ⊤ := .of_forall fun p => ENNReal.ofReal_lt_top
  have hr : hypVolume.restrict D = (volume.restrict D).withDensity hypDensity := restrict_withDensity' D _
  have hae : (fun p => (hypDensity p).toReal • (κ p * (p 2 : ℂ) ^ 3)) =ᵐ[volume.restrict D] κ := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)] with p h4
    have h5 : (0 : ℝ) < p 2 := h4
    rw [hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
    have h6 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
    push_cast
    field_simp
  constructor
  · rw [hr, integral_withDensity_eq_integral_toReal_smul measurable_hypDensity hlt]
    exact (integral_congr_ae hae).symm
  · rw [IntegrableOn, IntegrableOn, hr, integrable_withDensity_iff_integrable_smul' measurable_hypDensity hlt]
    exact (integrable_congr hae).symm

end QOU.HyperbolicVolume.Neumann

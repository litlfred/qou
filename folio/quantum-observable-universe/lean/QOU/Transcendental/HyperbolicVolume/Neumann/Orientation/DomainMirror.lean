import QOU.BraidsAndKnots.NeumannFrames.Mirror
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.MeasurePreservingMirror

/-!
# The mirror image of a fundamental domain

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 setIntegral_mirror
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **The mirror image of a fundamental domain** is a fundamental domain for the complex conjugate group, and the integral of the mirror image
of a density is minus the complex conjugate. -/
theorem setIntegral_mirror {κ : (Fin 3 → ℝ) → ℂ} {D : Set (Fin 3 → ℝ)} (hF : IsFundamentalDomain Γ D hypVolume) (hi : IntegrableOn κ D) :
    IsFundamentalDomain (Γ.map bar.toMonoidHom) (mirror ⁻¹' D) hypVolume ∧ IntegrableOn (fun p => -star (κ (mirror p))) (mirror ⁻¹' D) ∧
      ∫ p in mirror ⁻¹' D, -star (κ (mirror p)) = -star (∫ p in D, κ p) := by
  obtain ⟨m1, m2⟩ := measurePreserving_mirror
  let f : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ) := ⟨mirror, mirror, mirror_mirror, mirror_mirror⟩
  let e : (Fin 3 → ℝ) ≃ᵐ (Fin 3 → ℝ) := ⟨f, m1.measurable, m1.measurable⟩
  have m1' : MeasurePreserving e volume volume := m1
  refine ⟨?_, ?_, ?_⟩
  · refine hF.preimage_of_equiv m2.quasiMeasurePreserving (bar.subgroupMap Γ).bijective fun γ p => ?_
    show mirror (bar (γ : SL2C) • p) = (γ : SL2C) • mirror p
    rw [mirror_smul, bar_bar]
  · have h1 : IntegrableOn (κ ∘ e) (e ⁻¹' D) := (m1'.integrableOn_comp_preimage e.measurableEmbedding).2 hi
    exact (Complex.conjCLE.toContinuousLinearMap.integrable_comp h1).neg
  · rw [integral_neg, ← m1'.setIntegral_preimage_emb e.measurableEmbedding κ D]
    exact congrArg _ integral_conj

end QOU.HyperbolicVolume.Neumann

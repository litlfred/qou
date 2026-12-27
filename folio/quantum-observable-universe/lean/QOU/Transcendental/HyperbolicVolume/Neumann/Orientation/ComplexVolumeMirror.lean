import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.FrameFieldMirror
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.DensityMirror

/-!
# The complex volume of the mirror image

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 IsComplexVolume.mirror
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem FrameField.IsDensity.mirror {S : FrameField Γ} {κ : (Fin 3 → ℝ) → ℂ} (hκ : S.IsDensity κ) :
    S.mirror.IsDensity fun p => -star (κ (Neumann.mirror p)) := by
  intro p hp U β hU hpU hβ hs
  have hV : IsOpen (Neumann.mirror ⁻¹' U) := hU.preimage continuous_mirror
  have hm : Neumann.mirror p ∈ Neumann.mirror ⁻¹' U := by rw [mem_preimage, mirror_mirror]; exact hpU
  have h := hκ (Neumann.mirror p) hp _ _ hV hm hβ.mirror fun q hq => by
    have := (hs _ hq).bar
    rwa [show S.mirror.s (Neumann.mirror q) = bar (S.s q) from congrArg (fun q => bar (S.s q)) (mirror_mirror q), bar_bar] at this
  have h' := density_mirror (p := p) fun i j => ((hβ.mirror i j).contDiffAt (hV.mem_nhds hm)).differentiableAt (by simp)
  simp only [mirror_mirror, bar_bar] at h'
  show -star (κ (Neumann.mirror p)) = _
  rw [h, h']

/-- **The complex volume of the mirror image is the complex conjugate**: if a special singular frame field on `ℍ³/Γ` gives the complex volume
`V`, then one on the quotient by the complex conjugate group gives the conjugate of `V`. It holds for every subgroup of `SL(2, ℂ)`. -/
theorem IsComplexVolume.mirror {V : ℂ} (h : IsComplexVolume Γ V) : IsComplexVolume (Γ.map bar.toMonoidHom) (star V) := by
  obtain ⟨S, κ, D, hκ, hD, hF, hi, rfl⟩ := h
  obtain ⟨m1, m2⟩ := measurePreserving_mirror
  let f : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ) := ⟨Neumann.mirror, Neumann.mirror, mirror_mirror, mirror_mirror⟩
  let e : (Fin 3 → ℝ) ≃ᵐ (Fin 3 → ℝ) := ⟨f, m1.measurable, m1.measurable⟩
  have m1' : MeasurePreserving e volume volume := m1
  refine ⟨S.mirror, _, Neumann.mirror ⁻¹' D, hκ.mirror, fun p hp => show Neumann.mirror p ∈ upperHalfSpace from hD hp, ?_, ?_, ?_⟩
  · let E : Γ ≃* Γ.map bar.toMonoidHom := bar.subgroupMap Γ
    refine hF.preimage_of_equiv m2.quasiMeasurePreserving E.bijective fun γ p => ?_
    show Neumann.mirror (bar (γ : SL2C) • p) = (γ : SL2C) • Neumann.mirror p
    rw [mirror_smul, bar_bar]
  · have h1 : IntegrableOn (κ ∘ e) (e ⁻¹' D) := (m1'.integrableOn_comp_preimage e.measurableEmbedding).2 hi
    exact (Complex.conjCLE.toContinuousLinearMap.integrable_comp h1).neg
  · have h1 : ∫ p in Neumann.mirror ⁻¹' D, -star (κ (Neumann.mirror p)) = -star (∫ p in D, κ p) := by
      rw [integral_neg, ← m1'.setIntegral_preimage_emb e.measurableEmbedding κ D]
      exact congrArg _ integral_conj
    have h2 : ∑ j, (S.mirror.curve j).torsion = star (∑ j, (S.curve j).torsion) := by
      rw [star_sum]; exact Finset.sum_congr rfl fun j _ => (S.curve j).torsion_mirror
    have h3 : star ((Real.pi : ℂ) / 2) = Real.pi / 2 := by
      rw [show (Real.pi : ℂ) / 2 = ((Real.pi / 2 : ℝ) : ℂ) by push_cast; rfl]; exact Complex.conj_ofReal _
    rw [h1, h2, star_sub, star_mul', star_mul', h3, show star Complex.I = -Complex.I from Complex.conj_I]
    ring

end QOU.HyperbolicVolume.Neumann

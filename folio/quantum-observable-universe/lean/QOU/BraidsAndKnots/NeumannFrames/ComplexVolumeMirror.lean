import QOU.BraidsAndKnots.NeumannFrames.FrameFieldMirror
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.DensityMirror
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.DomainMirror

/-!
# The complex volume of the mirror image
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem FrameField.IsDensity.mirror {S : FrameField Γ} {κ : (Fin 3 → ℝ) → ℂ} (hκ : S.IsDensity κ) :
    S.mirror.IsDensity fun p => -star (κ (Neumann.mirror p)) := by
  intro p hp U β hU hpU hβ hs
  have hV : IsOpen (Neumann.mirror ⁻¹' U) := hU.preimage contDiff_mirror.continuous
  have hm : Neumann.mirror p ∈ Neumann.mirror ⁻¹' U := by rw [mem_preimage, mirror_mirror]; exact hpU
  have h := hκ (Neumann.mirror p) hp _ _ hV hm hβ.mirror fun q hq => by
    have := (hs _ hq).bar
    rwa [show S.mirror.s (Neumann.mirror q) = bar (S.s q) from congrArg (fun q => bar (S.s q)) (mirror_mirror q), bar_bar] at this
  have h' := density_mirror (p := p) fun i j => ((hβ.mirror i j).contDiffAt (hV.mem_nhds hm)).differentiableAt (by simp)
  simp only [mirror_mirror, bar_bar] at h'
  show -star (κ (Neumann.mirror p)) = _
  rw [h, h']

theorem star_real_half (r : ℝ) : star ((r : ℂ) / 2) = r / 2 := by
  rw [Complex.star_def, map_div₀, Complex.conj_ofReal, Complex.conj_ofNat]

/-- **The complex volume of the mirror image is the complex conjugate**: if a special singular frame field on `ℍ³/Γ` gives the complex volume
`V`, then one on the quotient by the complex conjugate group gives the conjugate of `V`. It holds for every subgroup of `SL(2, ℂ)`. -/
theorem IsComplexVolume.mirror {V : ℂ} (h : IsComplexVolume Γ V) : IsComplexVolume (Γ.map bar.toMonoidHom) (star V) := by
  obtain ⟨S, κ, D, hκ, hD, hF, hi, rfl⟩ := h
  obtain ⟨h1, h2, h3⟩ := setIntegral_mirror hF hi
  refine ⟨S.mirror, _, Neumann.mirror ⁻¹' D, hκ.mirror, fun p hp => show Neumann.mirror p ∈ upperHalfSpace from hD hp, h1, h2, ?_⟩
  have h4 : ∑ j, (S.mirror.curve j).torsion = star (∑ j, (S.curve j).torsion) := by
    rw [star_sum]; exact Finset.sum_congr rfl fun j _ => (S.curve j).torsion_mirror
  rw [h3, h4, star_sub, star_mul', star_mul', star_real_half, show star Complex.I = -Complex.I from Complex.conj_I]
  ring

/-- **Orientation reversal changes the sign of the Chern–Simons invariant**, for every subgroup of `SL(2, ℂ)`. -/
theorem IsChernSimons.mirror {x : ℝ} (h : IsChernSimons Γ x) : IsChernSimons (Γ.map bar.toMonoidHom) (-x) := by
  obtain ⟨V, hV, rfl⟩ := h
  exact ⟨_, hV.mirror, (Complex.conj_im V).symm⟩

end QOU.HyperbolicVolume.Neumann

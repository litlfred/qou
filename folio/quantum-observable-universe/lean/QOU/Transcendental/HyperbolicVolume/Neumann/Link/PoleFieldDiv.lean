import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv.DensityMulLeft

/-!
# The derivative of the 2-form that compares two frame fields

Archimedean step: T3 div_poleField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- **The derivative of the 2-form.** -/
theorem div_poleField {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) {k : SL2C} (hk : IsUnitary k) {s s' β σ : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}
    (hβ : IsLift s p β) (hσ : IsLift s' p σ) (hu : ∀ᶠ q in 𝓝 p, IsUnitary ((σ q)⁻¹ * β q)) :
    div (poleField ψ k β σ) p = 2 * density σ p - 2 * density β p +
      2 * ((1 - radialFactor ψ (quat (k * ((σ p)⁻¹ * β p)) 0) : ℝ) : ℂ) * density (fun q => (σ q)⁻¹ * β q) p := by
  have hv := hβ.inv_mul hσ
  have hw := hv.mul_left k
  have hX := hw.contDiffAt_quat
  have hwu : ∀ᶠ q in 𝓝 p, IsUnitary (k * ((σ q)⁻¹ * β q)) := hu.mono fun q hq => hk.mul hq
  have h1 : div (mixedField β fun q => (σ q)⁻¹ * β q) p = 2 * density σ p - 2 * density β p + 2 * density (fun q => (σ q)⁻¹ * β q) p := by
    have h2 := density_mul_inv hβ.contDiffAt hv.contDiffAt
    have h3 : (fun q => β q * ((σ q)⁻¹ * β q)⁻¹) = σ := funext fun q => by group
    rw [h3] at h2
    rw [div_mixedField]
    linear_combination -h2
  have h4 : div (sphereField ψ fun q => quat (k * ((σ q)⁻¹ * β q))) p =
      -((radialFactor ψ (quat (k * ((σ p)⁻¹ * β p)) 0) : ℝ) : ℂ) / 2 * density (fun q => (σ q)⁻¹ * β q) p := by
    rw [div_sphereField (hψ.differentiable one_ne_zero _) hX (hwu.mono fun q hq => hq.dot_quat), ← density_mul_left k hv,
      (density_eq_sig (fun i j => (hw.contDiffAt i j).differentiableAt (by norm_num)) hwu).2, radialFactor]
    push_cast; ring
  have h5 : div (poleField ψ k β σ) p = div (mixedField β fun q => (σ q)⁻¹ * β q) p +
      4 * div (sphereField ψ fun q => quat (k * ((σ q)⁻¹ * β q))) p := by
    simp only [div, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    have a1 := ((contDiffAt_mixedField hβ.contDiffAt hv.contDiffAt i).differentiableAt one_ne_zero).hasFDerivAt
    have a2 := ((IsLift.contDiffAt_sphereField hψ hw i).differentiableAt one_ne_zero).hasFDerivAt
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single i 1)) (a1.add (a2.const_mul 4)).fderiv).trans ?_
    simp
  rw [h5, h1, h4]
  push_cast; ring

end QOU.HyperbolicVolume.Neumann

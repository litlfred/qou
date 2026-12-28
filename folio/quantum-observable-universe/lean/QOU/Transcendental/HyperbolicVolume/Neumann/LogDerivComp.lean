import QOU.Core.SlTwoEntries
import QOU.Core.SlTwoForm
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.BraidsAndKnots.NeumannFrames.DensityTri

/-!
# The logarithmic derivative under a change of coordinates and a left translation

Archimedean step: T3 logDeriv_of_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- **The logarithmic derivative of `β'` if `β' ∘ φ = γ β` near `p`**, with a constant `γ`. -/
theorem logDeriv_of_comp {β β' : (Fin 3 → ℝ) → SL2C} {φ : (Fin 3 → ℝ) → Fin 3 → ℝ} {L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)} {p : Fin 3 → ℝ}
    (γ : SL2C) (hφ : HasFDerivAt φ L p) (hβ' : ∀ i j, DifferentiableAt ℝ (fun q => β' q i j) (φ p))
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p) (h : ∀ᶠ q in 𝓝 p, β' (φ q) = γ * β q) (k : Fin 3) :
    logDeriv β p k = fun i => (L (Pi.single k 1) 0 : ℂ) * logDeriv β' (φ p) 0 i +
      L (Pi.single k 1) 1 * logDeriv β' (φ p) 1 i + L (Pi.single k 1) 2 * logDeriv β' (φ p) 2 i := by
  have h0 : β' (φ p) = γ * β p := h.self_of_nhds
  have hd : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := sl_det γ
  have e1 : ∀ k i j, γ i 0 * partialDeriv β p k 0 j + γ i 1 * partialDeriv β p k 1 j =
      ∑ m, (L (Pi.single k 1) m : ℂ) * partialDeriv β' (φ p) m i j := fun k i j => by
    have a1 : HasFDerivAt (fun q => β' (φ q) i j) ((fderiv ℝ (fun q => β' q i j) (φ p)).comp L) p :=
      (hβ' i j).hasFDerivAt.comp p hφ
    have a2 : HasFDerivAt (fun q => (γ * β q) i j) _ p := a1.congr_of_eventuallyEq (h.mono fun q hq => by show (γ * β q) i j = β' (φ q) i j; rw [hq])
    have a3 : HasFDerivAt (fun q => (γ * β q) i j) (γ i 0 • fderiv ℝ (fun q => β q 0 j) p + γ i 1 • fderiv ℝ (fun q => β q 1 j) p) p := by
      have := ((hβ 0 j).hasFDerivAt.const_mul (γ i 0)).add ((hβ 1 j).hasFDerivAt.const_mul (γ i 1))
      refine this.congr_of_eventuallyEq (Eventually.of_forall fun q => ?_)
      simp [mul_entry]
    have a4 := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) (a3.unique a2)
    refine a4.trans ?_
    show fderiv ℝ (fun q => β' q i j) (φ p) (L (Pi.single k 1)) = _
    conv_lhs => rw [show L (Pi.single k 1) = ∑ m, L (Pi.single k 1) m • (Pi.single m 1 : Fin 3 → ℝ) from by
      ext t; simp [Finset.sum_apply, Pi.single_apply]]
    rw [map_sum]
    exact Finset.sum_congr rfl fun m _ => by rw [map_smul, Complex.real_smul]; rfl
  have g : ∀ i j, β' (φ p) i j = γ i 0 * β p 0 j + γ i 1 * β p 1 j := fun i j => by
    rw [h0]; simp [mul_entry]
  have e := fun i j => (e1 k i j).trans (Fin.sum_univ_three _)
  funext i
  fin_cases i
  · show formH _ _ = _ * formH _ _ + _ * formH _ _ + _ * formH _ _
    simp only [formH, g]
    linear_combination (γ 1 0 * β p 0 1 + γ 1 1 * β p 1 1) * e 0 0 - (γ 0 0 * β p 0 1 + γ 0 1 * β p 1 1) * e 1 0 -
      (β p 1 1 * partialDeriv β p k 0 0 - β p 0 1 * partialDeriv β p k 1 0) * hd
  · show formE _ _ = _ * formE _ _ + _ * formE _ _ + _ * formE _ _
    simp only [formE, g]
    linear_combination (γ 1 0 * β p 0 1 + γ 1 1 * β p 1 1) * e 0 1 - (γ 0 0 * β p 0 1 + γ 0 1 * β p 1 1) * e 1 1 -
      (β p 1 1 * partialDeriv β p k 0 1 - β p 0 1 * partialDeriv β p k 1 1) * hd
  · show formF _ _ = _ * formF _ _ + _ * formF _ _ + _ * formF _ _
    simp only [formF, g]
    linear_combination (γ 0 0 * β p 0 0 + γ 0 1 * β p 1 0) * e 1 0 - (γ 1 0 * β p 0 0 + γ 1 1 * β p 1 0) * e 0 0 -
      (β p 0 0 * partialDeriv β p k 1 0 - β p 1 0 * partialDeriv β p k 0 0) * hd

end QOU.HyperbolicVolume.Neumann

import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmulDet
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.DivPull
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDetMap
import QOU.BraidsAndKnots.NeumannFrames.ContDiffAtSmul

/-!
# The divergence of an invariant 2-form

Archimedean step: T3 div_of_invariant
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **The divergence of an invariant 2-form is an invariant density.** -/
theorem div_of_invariant {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (γ : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace)
    (hW : ∀ i, ContDiffAt ℝ 1 (fun q => W q i) (γ • p)) (h : ∀ᶠ q in 𝓝 p, ∀ i, ((γ • q) 2 : ℂ) ^ 3 * W (γ • q) i =
      (q 2 : ℂ) ^ 3 * ∑ j, (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) q (Pi.single j 1) i : ℂ) * W q j) :
    (∀ᶠ q in 𝓝 p, ∀ i, ((fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) q).det : ℂ) * W (γ • q) i =
      ∑ j, (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) q (Pi.single j 1) i : ℂ) * W q j) ∧ ((γ • p) 2 : ℂ) ^ 3 * div W (γ • p) = (p 2 : ℂ) ^ 3 * div W p := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  have h1 : ∀ᶠ q in 𝓝 p, ∀ i, ((fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) q).det : ℂ) * W (γ • q) i =
      ∑ j, (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) q (Pi.single j 1) i : ℂ) * W q j := by
    filter_upwards [h, hopen.eventually_mem hp] with q hq hqu i
    have h2 : (q 2 : ℂ) ^ 3 ≠ 0 := pow_ne_zero 3 (Complex.ofReal_ne_zero.2 (ne_of_gt hqu))
    refine mul_left_cancel₀ h2 ((hq i).symm.trans ?_).symm
    have h3 := (det_fderiv_smul γ hqu).2.1
    rw [← Complex.ofReal_pow, ← h3]; push_cast; ring
  refine ⟨h1, ?_⟩
  have hφ : ContDiffAt ℝ 2 (fun q : Fin 3 → ℝ => γ • q) p := contDiffAt_smul (Γ := ⊤) ⟨γ, trivial⟩ hp
  have h4 := (div_pullField hφ hW).2
  have h5 : ∀ᶠ q in 𝓝 p, pullField W (fun q : Fin 3 → ℝ => γ • q) q = W q := by
    filter_upwards [h1, hopen.eventually_mem hp] with q hq hqu
    have h6 := triDet_map _ hq
    have h7 : ((fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) q).det : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (det_fderiv_smul γ hqu).2.2.ne'
    have h8 := fun a b => mul_left_cancel₀ h7 (h6 a b)
    funext i
    fin_cases i
    · exact (h8 (Pi.single 1 1) (Pi.single 2 1)).trans (by simp [triDet])
    · exact (h8 (Pi.single 2 1) (Pi.single 0 1)).trans (by simp [triDet])
    · exact (h8 (Pi.single 0 1) (Pi.single 1 1)).trans (by simp [triDet])
  have h6 : div (pullField W fun q : Fin 3 → ℝ => γ • q) p = div W p :=
    Finset.sum_congr rfl fun i _ => by rw [Filter.EventuallyEq.fderiv_eq (h5.mono fun q hq => congrFun hq i)]
  have h7 : triDet (fun i => (partialPt (fun q : Fin 3 → ℝ => γ • q) p 0 i : ℂ)) (partialPt (fun q : Fin 3 → ℝ => γ • q) p 1)
      (partialPt (fun q : Fin 3 → ℝ => γ • q) p 2) = ((fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) p).det : ℂ) := triDet_partialPt_eq_det _
  rw [h6, h7] at h4
  rw [h4, ← Complex.ofReal_pow ((γ • p) 2), ← (det_fderiv_smul γ hp).2.1]
  push_cast; ring

end QOU.HyperbolicVolume.Neumann

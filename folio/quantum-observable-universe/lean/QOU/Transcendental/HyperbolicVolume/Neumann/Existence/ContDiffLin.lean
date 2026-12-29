import QOU.BraidsAndKnots.NeumannFrames.Lin
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The linear frame is smooth

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 contDiffOn_lin
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- **The linear frame is smooth.** -/
theorem contDiffOn_lin : SmoothOn lin upperHalfSpace := by
  have hx : ∀ k : Fin 3, ContDiffOn ℝ (⊤ : ℕ∞) (fun p : Fin 3 → ℝ => ((p k : ℝ) : ℂ)) upperHalfSpace := fun k =>
    (Complex.ofRealCLM.contDiff.comp (contDiff_apply ℝ (fun _ => ℝ) k)).contDiffOn
  have hs : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : Fin 3 → ℝ => Real.sqrt (p 2)) upperHalfSpace :=
    (contDiff_apply ℝ (fun _ => ℝ) 2).contDiffOn.sqrt fun p hp => ne_of_gt hp
  have hr : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : Fin 3 → ℝ => ((Real.sqrt (p 2) : ℝ) : ℂ)) upperHalfSpace := Complex.ofRealCLM.contDiff.comp_contDiffOn hs
  have hi : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : Fin 3 → ℝ => (((Real.sqrt (p 2))⁻¹ : ℝ) : ℂ)) upperHalfSpace :=
    Complex.ofRealCLM.contDiff.comp_contDiffOn (hs.inv fun p hp => (Real.sqrt_pos.2 hp).ne')
  have he : ∀ p (hp : p ∈ upperHalfSpace), lin p 0 0 = Real.sqrt (p 2) ∧ lin p 0 1 = (p 0 + p 1 * Complex.I) / Real.sqrt (p 2) ∧ lin p 1 0 = 0 ∧
      lin p 1 1 = 1 / Real.sqrt (p 2) := fun p hp => by rw [lin_eq hp]; exact slMk_entries _ _ _ _ _
  intro i j
  fin_cases i <;> fin_cases j
  · exact hr.congr fun p hp => (he p hp).1
  · exact (((hx 0).add ((hx 1).mul contDiffOn_const)).mul hi).congr fun p hp => by rw [Complex.ofReal_inv, ← div_eq_mul_inv]; exact (he p hp).2.1
  · exact contDiffOn_const.congr fun p hp => (he p hp).2.2.1
  · exact hi.congr fun p hp => by rw [Complex.ofReal_inv, ← one_div]; exact (he p hp).2.2.2

end QOU.HyperbolicVolume.Neumann

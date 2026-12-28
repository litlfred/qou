import QOU.BraidsAndKnots.NeumannFrames.Circ
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# The phase is a smooth function

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 contDiffOn_circ
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- **The phase of a smooth function without zeros is smooth.** -/
theorem contDiffOn_circ {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Set E} {f : E → ℂ} (hf : ContDiffOn ℝ (⊤ : ℕ∞) f U)
    (h0 : ∀ p ∈ U, f p ≠ 0) : ContDiffOn ℝ (⊤ : ℕ∞) (fun p => (circ (f p) : ℂ)) U := by
  have h1 : ContDiffOn ℝ (⊤ : ℕ∞) (fun p => ((‖f p‖⁻¹ : ℝ) : ℂ)) U :=
    Complex.ofRealCLM.contDiff.comp_contDiffOn ((hf.norm ℝ h0).inv fun p hp => norm_ne_zero_iff.2 (h0 p hp))
  refine (hf.mul h1).congr fun p hp => ?_
  rw [coe_circ (h0 p hp), Complex.ofReal_inv]

end QOU.HyperbolicVolume.Neumann

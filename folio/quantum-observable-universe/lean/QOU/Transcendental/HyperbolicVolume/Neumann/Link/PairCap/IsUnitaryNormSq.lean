import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid
import QOU.BraidsAndKnots.NeumannFrames.IsUnitaryAbsQuatLt

/-!
# `IsUnitary.norm_sq`

Archimedean step: T1 IsUnitary.norm_sq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem IsUnitary.norm_sq {g : SL2C} (h : IsUnitary g) : ‖g 0 0‖ ^ 2 + ‖g 0 1‖ ^ 2 = 1 := by
  have h2 := h.dot_quat
  have e : dot (quat g) (quat g) = (g 0 0).re * (g 0 0).re + (g 0 0).im * (g 0 0).im + (g 0 1).re * (g 0 1).re + (g 0 1).im * (g 0 1).im := rfl
  rw [e] at h2
  rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.normSq_apply]
  linear_combination h2

end QOU.HyperbolicVolume.Neumann

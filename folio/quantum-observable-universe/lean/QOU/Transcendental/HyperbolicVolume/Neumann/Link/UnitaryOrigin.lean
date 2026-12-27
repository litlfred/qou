import QOU.Core.PoincareOrigin
import QOU.BraidsAndKnots.NeumannFrames.Quat
import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin

/-!
# Unitary matrices fix the origin

Archimedean step: T1 IsUnitary.smul_origin
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

/-- A unitary matrix fixes the origin. -/
theorem IsUnitary.smul_origin {g : SL2C} (h : IsUnitary g) : g • origin = origin := by
  obtain ⟨h1, h2⟩ := h
  have h3 : (g 0 0).re ^ 2 + (g 0 0).im ^ 2 + (g 0 1).re ^ 2 + (g 0 1).im ^ 2 = 1 := by
    have h4 := congrArg Complex.re (sl_det g)
    rw [h1, h2] at h4
    simp at h4
    linear_combination h4
  have h5 : rowNorm g = 1 := by
    rw [rowNorm, h1, h2]; simp; linear_combination h3
  have h6 : originNum g = ![0, 0, 1] := by
    rw [originNum, h1, h2]
    funext i
    fin_cases i <;> simp <;> ring
  rw [QOU.HyperbolicVolume.Neumann.smul_origin, h5, h6, inv_one, one_smul]; rfl

end QOU.HyperbolicVolume.Neumann

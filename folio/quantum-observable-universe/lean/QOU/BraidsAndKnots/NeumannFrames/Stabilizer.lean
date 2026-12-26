import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin
import QOU.BraidsAndKnots.NeumannFrames.Quat

/-!
# The stabilizer of the base point consists of the unitary elements
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries QOU.Core.PoincareOrigin
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

theorem isUnitary_of_smul_origin {g : SL2C} (h : g • origin = origin) : IsUnitary g := by
  rw [smul_origin] at h
  have h2 : (rowNorm g)⁻¹ * 1 = 1 := congrFun h 2
  have hN : rowNorm g = 1 := by rwa [mul_one, inv_eq_one] at h2
  rw [hN, inv_one, one_smul] at h
  have h0 : (g 0 0).re * (g 1 0).re + (g 0 0).im * (g 1 0).im + (g 0 1).re * (g 1 1).re + (g 0 1).im * (g 1 1).im = 0 := congrFun h 0
  have h1 : (g 0 0).im * (g 1 0).re - (g 0 0).re * (g 1 0).im + (g 0 1).im * (g 1 1).re - (g 0 1).re * (g 1 1).im = 0 := congrFun h 1
  have e0 : g 0 0 * star (g 1 0) + g 0 1 * star (g 1 1) = 0 := by
    apply Complex.ext
    · simp; linear_combination h0
    · simp; linear_combination h1
  have e1 : g 1 0 * star (g 1 0) + g 1 1 * star (g 1 1) = 1 := by
    rw [rowNorm] at hN
    apply Complex.ext
    · simp; linear_combination hN
    · simp; ring
  have hd := sl_det g
  refine ⟨?_, ?_⟩
  · have : star (g 1 0) = -g 0 1 := by linear_combination -star (g 1 0) * hd + g 1 1 * e0 - g 0 1 * e1
    rw [← star_star (g 1 0), this, star_neg]
  · have : star (g 1 1) = g 0 0 := by linear_combination -star (g 1 1) * hd - g 1 0 * e0 + g 0 0 * e1
    rw [← this, star_star]

end QOU.HyperbolicVolume.Neumann

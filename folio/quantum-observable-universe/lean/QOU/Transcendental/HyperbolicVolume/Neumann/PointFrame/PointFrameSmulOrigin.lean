import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame.PointFrameEntries

/-!
# `pointFrame_smul_origin`

Archimedean step: T1 pointFrame_smul_origin
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

noncomputable section

theorem pointFrame_smul_origin {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : pointFrame p • origin = p := by
  have hp' : (0 : ℝ) < p 2 := hp
  obtain ⟨a, b, c, d⟩ := pointFrame_entries p
  have h1 : Real.exp (-(Real.log (p 2) / 2)) * Real.exp (-(Real.log (p 2) / 2)) = (p 2)⁻¹ := by
    rw [← Real.exp_add, show -(Real.log (p 2) / 2) + -(Real.log (p 2) / 2) = -Real.log (p 2) by ring, Real.exp_neg, Real.exp_log hp']
  have h2 : rowNorm (pointFrame p) = (p 2)⁻¹ := by
    rw [rowNorm, c, d, ← h1]; simp only [Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im]; ring
  rw [smul_origin, h2, inv_inv]
  funext i
  fin_cases i
  · show p 2 * originNum (pointFrame p) 0 = p 0
    simp only [originNum, a, b, c, d, Matrix.cons_val_zero, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.zero_re, Complex.zero_im]
    linear_combination p 2 * p 0 * h1 + p 0 * mul_inv_cancel₀ hp'.ne'
  · show p 2 * originNum (pointFrame p) 1 = p 1
    simp only [originNum, a, b, c, d, Matrix.cons_val_one, Matrix.cons_val_zero, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.zero_re, Complex.zero_im]
    linear_combination p 2 * p 1 * h1 + p 1 * mul_inv_cancel₀ hp'.ne'
  · show p 2 * 1 = p 2
    exact mul_one _

end

end QOU.HyperbolicVolume.Neumann

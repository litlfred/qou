import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull

/-!
# A smooth map from `ℍ³` to `SL(2, ℂ)` with `pointFrame p • origin = p`

The upper triangular matrix with the diagonal `(e^{l/2}, e^{-l/2})`, where `l` is the logarithm of the height.

Archimedean step: T1 contDiffAt_pointFrame
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

noncomputable section

/-- The upper triangular matrix that carries the origin to `p`. -/
def pointFrame (p : Fin 3 → ℝ) : SL2C :=
  slMk (Real.exp (Real.log (p 2) / 2) : ℝ) (((p 0 : ℝ) + (p 1 : ℝ) * Complex.I) * (Real.exp (-(Real.log (p 2) / 2)) : ℝ)) 0
    (Real.exp (-(Real.log (p 2) / 2)) : ℝ) (by
      rw [mul_zero, sub_zero, ← Complex.ofReal_mul, ← Real.exp_add, add_neg_cancel, Real.exp_zero, Complex.ofReal_one])

theorem pointFrame_entries (p : Fin 3 → ℝ) : pointFrame p 0 0 = (Real.exp (Real.log (p 2) / 2) : ℝ) ∧
    pointFrame p 0 1 = ((p 0 : ℝ) + (p 1 : ℝ) * Complex.I) * (Real.exp (-(Real.log (p 2) / 2)) : ℝ) ∧ pointFrame p 1 0 = 0 ∧
    pointFrame p 1 1 = (Real.exp (-(Real.log (p 2) / 2)) : ℝ) := slMk_entries _ _ _ _ _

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

/-- **The entries are smooth.** -/
theorem contDiffAt_pointFrame {n : WithTop ℕ∞} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) (i j : Fin 2) : ContDiffAt ℝ n (fun q => pointFrame q i j) p := by
  have h2 : ∀ k, ContDiffAt ℝ n (fun q : Fin 3 → ℝ => q k) p := fun k => (contDiff_apply ℝ ℝ k).contDiffAt
  have hl : ContDiffAt ℝ n (fun q : Fin 3 → ℝ => Real.log (q 2) / 2) p := ((h2 2).log (show (0 : ℝ) < p 2 from hp).ne').div_const 2
  have ho : ∀ {f : (Fin 3 → ℝ) → ℝ}, ContDiffAt ℝ n f p → ContDiffAt ℝ n (fun q => (f q : ℂ)) p := fun hf =>
    Complex.ofRealCLM.contDiff.contDiffAt.comp p hf
  have e := fun q => pointFrame_entries q
  fin_cases i <;> fin_cases j
  · exact (ho hl.exp).congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).1)
  · exact (((ho (h2 0)).add ((ho (h2 1)).mul contDiffAt_const)).mul (ho hl.neg.exp)).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun q => (e q).2.1)
  · exact contDiffAt_const.congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).2.2.1)
  · exact (ho hl.neg.exp).congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).2.2.2)

end

end QOU.HyperbolicVolume.Neumann

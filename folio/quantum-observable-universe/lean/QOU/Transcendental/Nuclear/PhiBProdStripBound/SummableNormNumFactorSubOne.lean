import QOU.Transcendental.Nuclear.PhiBProdStripBound.NormTprodOneAddLe
import QOU.Transcendental.QCalculus.PhiBProd
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Field

/-!
# `PhiBProdStripBound`, step 2 of 7: `summable_norm_numFactor_sub_one`

Split from `QOU.Transcendental.Nuclear.PhiBProdStripBound` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_norm_numFactor_sub_one
-/

open Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdStripBound

/-- Summability of `‖numFactor − 1‖` on the branch `Im b² > 0` (the geometric factor norms). -/
theorem summable_norm_numFactor_sub_one (b z : ℂ) (hβ : 0 < (b ^ 2).im) :
    Summable (fun k : ℕ => ‖numFactor b z k - 1‖) := by
  have hconv : (fun k : ℕ => ‖numFactor b z k - 1‖)
      = fun k : ℕ => ‖Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
          + 2 * (Real.pi : ℂ) * b * z)‖ := by
    funext k; unfold numFactor; rw [add_sub_cancel_left]
  rw [hconv]
  have hc : (2 * (Real.pi : ℂ) * I * b ^ 2).re < 0 := by
    have h : (2 * (Real.pi : ℂ) * I * b ^ 2).re = -(2 * Real.pi * (b ^ 2).im) := by
      simp [Complex.mul_re, Complex.mul_im]
    rw [h]; have : (0 : ℝ) < 2 * Real.pi * (b ^ 2).im := by positivity
    linarith
  have hnorm : (fun k : ℕ =>
      ‖Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * b * z)‖)
      = fun k => Real.exp ((Real.pi : ℂ) * I * b ^ 2 + 2 * (Real.pi : ℂ) * b * z).re
          * Real.exp (2 * (Real.pi : ℂ) * I * b ^ 2).re ^ k := by
    funext k
    rw [show (Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * b * z
        = ((Real.pi : ℂ) * I * b ^ 2 + 2 * (Real.pi : ℂ) * b * z)
          + (k : ℂ) * (2 * (Real.pi : ℂ) * I * b ^ 2) from by ring, Complex.norm_exp]
    have hre : (((Real.pi : ℂ) * I * b ^ 2 + 2 * (Real.pi : ℂ) * b * z)
        + (k : ℂ) * (2 * (Real.pi : ℂ) * I * b ^ 2)).re
        = ((Real.pi : ℂ) * I * b ^ 2 + 2 * (Real.pi : ℂ) * b * z).re
          + (k : ℝ) * (2 * (Real.pi : ℂ) * I * b ^ 2).re := by
      simp [Complex.add_re, Complex.mul_re, Complex.natCast_re, Complex.natCast_im]
    rw [hre, Real.exp_add, Real.exp_nat_mul]
  rw [hnorm]
  exact (summable_geometric_of_lt_one (Real.exp_pos _).le
    (Real.exp_lt_one_iff.mpr hc)).mul_left _
end QOU.QBeta.PhiBProdStripBound

import QOU.Transcendental.Nuclear.PhiBProdStripBound.SummableNormNumFactorSubOne
import QOU.Transcendental.QCalculus.PhiBProd
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Field

/-!
# `PhiBProdStripBound`, step 3 of 7: `summable_norm_denFactor_sub_one`

Split from `QOU.Transcendental.Nuclear.PhiBProdStripBound` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_norm_denFactor_sub_one
-/

open Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdStripBound

/-- Summability of `‖denFactor − 1‖` on the branch `Im b² > 0`. -/
theorem summable_norm_denFactor_sub_one (b z : ℂ) (hβ : 0 < (b ^ 2).im) :
    Summable (fun k : ℕ => ‖denFactor b z k - 1‖) := by
  have hconv : (fun k : ℕ => ‖denFactor b z k - 1‖)
      = fun k : ℕ => ‖Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
          + 2 * (Real.pi : ℂ) * z / b)‖ := by
    funext k; unfold denFactor; rw [add_sub_cancel_left]
  rw [hconv]
  have hc : (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re < 0 := by
    have h1 : (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re
        = -(2 * Real.pi * (b ^ 2).im) / Complex.normSq (b ^ 2) := by
      simp [Complex.div_re, Complex.mul_re, Complex.mul_im, neg_div]
    have hns : 0 < Complex.normSq (b ^ 2) :=
      Complex.normSq_pos.mpr (fun h => by simp [h] at hβ)
    rw [h1]; have : (0 : ℝ) < 2 * Real.pi * (b ^ 2).im := by positivity
    exact div_neg_of_neg_of_pos (by linarith) hns
  have hnorm : (fun k : ℕ =>
      ‖Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * z / b)‖)
      = fun k => Real.exp (-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b).re
          * Real.exp (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re ^ k := by
    funext k
    rw [show -((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * z / b
        = (-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b)
          + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2) from by ring, Complex.norm_exp]
    have hre : ((-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b)
        + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2)).re
        = (-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b).re
          + (k : ℝ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re := by
      simp [Complex.add_re, Complex.mul_re, Complex.natCast_re, Complex.natCast_im]
    rw [hre, Real.exp_add, Real.exp_nat_mul]
  rw [hnorm]
  exact (summable_geometric_of_lt_one (Real.exp_pos _).le
    (Real.exp_lt_one_iff.mpr hc)).mul_left _
end QOU.QBeta.PhiBProdStripBound

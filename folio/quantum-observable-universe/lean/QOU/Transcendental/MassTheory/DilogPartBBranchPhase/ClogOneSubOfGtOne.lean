import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `DilogPartBBranchPhase`, step 1 of 2: `clog_one_sub_of_gt_one`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPhase` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPhase.lean`.

Archimedean step: T3 clog_one_sub_of_gt_one
-/

namespace QPochhammer

open Complex

/-- **Part B — the per-factor branch phase.**  For a negative real factor
    `1 − w` (`w > 1`), the principal complex logarithm picks up the `iπ`
    branch phase on top of the real log-magnitude:

    `Log(1 − w) = log(w − 1) + iπ`.

    This is the source of the branch-cut `iπ` tower in `(1−q)·log Φ_n` once
    `x qᵏ > 1` (i.e. `k > log_q(1/x)`), which the Part-A monotone-Riemann-sum
    argument does not see. -/
theorem clog_one_sub_of_gt_one (w : ℝ) (hw : 1 < w) :
    Complex.log ((1 - w : ℝ) : ℂ)
      = (Real.log (w - 1) : ℂ) + (Real.pi : ℂ) * Complex.I := by
  have hneg : (1 - w : ℝ) < 0 := by linarith
  apply Complex.ext
  · -- real parts:  Real.log ‖↑(1−w)‖ = w−1 magnitude,  iπ contributes nothing
    rw [Complex.log_re, Complex.norm_real, Real.norm_eq_abs, abs_of_neg hneg, neg_sub]
    simp [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im]
  · -- imaginary parts:  arg of a negative real is π
    rw [Complex.log_im, Complex.arg_ofReal_of_neg hneg]
    simp [Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im]

end QPochhammer

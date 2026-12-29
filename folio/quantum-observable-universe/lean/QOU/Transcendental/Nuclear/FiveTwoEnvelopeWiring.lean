import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The envelope, wired: `d/dφ V(x φ, y φ) = ∂V/∂x · x′` along the curve: the archimedean step

The algebraic part of this module lives in `QOU.Core.FiveTwoEnvelopeWiring` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `log_neg_ofReal` (kept with it, because their statements or proofs are analytic or use it: `deformedV`, `dVdx`, `dVdy`, `dV_collect`, `hasDerivAt_log_neg_of_slitPlane`, `hasDerivAt_log_neg_ofReal`, `hasDerivAt_deformedV_path`, `hasDerivAt_deformedV_envelope`, `hasDerivAt_re`, `hasDerivAt_re_deformedV_envelope`, `dVdy_eq_zero_iff_exp`, `curve_eq_zero_of_saddle`, …). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 log_neg_ofReal

Archimedean step: T3 `log_neg_ofReal`. The remaining 9 statement(s) of this file are one per module in the `FiveTwoEnvelopeWiring/` chain; import `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.ReDVdyMulEqZeroOfReal` for all of them.

-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt

/-- The deformed potential. -/
noncomputable def deformedV (p : ℂ × ℂ) : ℂ :=
  cLiTwoExt p.2 + cLiTwoExt (p.1 * p.2) + cLiTwoExt (p.2 / p.1) + Complex.log (-p.2) ^ 2

/-- `∂V/∂x = [−log(1 − x·y) + log(1 − y/x)] / x`. -/
noncomputable def dVdx (x y : ℂ) : ℂ :=
  (-Complex.log (1 - x * y) + Complex.log (1 - y / x)) / x

/-- `∂V/∂y = [−log(1−y) − log(1 − x·y) − log(1 − y/x) + 2·log(−y)] / y`. -/
noncomputable def dVdy (x y : ℂ) : ℂ :=
  (-Complex.log (1 - y) - Complex.log (1 - x * y) - Complex.log (1 - y / x)
    + 2 * Complex.log (-y)) / y

/-- **The collection step, with the logarithms held opaque.**

`L₁, L₂, L₃, M` stand for `log(1−y)`, `log(1 − x·y)`, `log(1 − y/x)`, `log(−y)`.
Keeping them as variables is not stylistic: `field_simp` rewrites `1 − y/x` to
`(x−y)/x`, and inside a logarithm that changes the branch. -/
theorem dV_collect {x y x' y' L₁ L₂ L₃ M : ℂ} (hx : x ≠ 0) (hy : y ≠ 0) :
    -(L₁ / y) * y' + -(L₂ / (x * y)) * (x' * y + x * y')
        + -(L₃ / (y / x)) * ((y' * x - y * x') / x ^ 2) + 2 * M * (y' / y)
      = ((-L₂ + L₃) / x) * x' + ((-L₁ - L₂ - L₃ + 2 * M) / y) * y' := by
  field_simp
  ring

/-- The exponentiated saddle condition **is** the curve. -/
theorem curve_eq_zero_of_saddle {x y : ℂ} (hx : x ≠ 0)
    (h : (1 - y) * (1 - x * y) * (1 - y / x) = y ^ 2) :
    curve x y = 0 := by
  rw [← deformed_saddle_iff_curve]
  field_simp at h
  linear_combination -h

/-- `log(−r) = log r + iπ` for real `r > 0`. -/
theorem log_neg_ofReal {r : ℝ} (hr : 0 < r) :
    Complex.log (-(r : ℂ)) = ((Real.log r : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I := by
  have hneg : -(r : ℂ) = ((-r : ℝ) : ℂ) := by push_cast; ring
  rw [hneg, Complex.log, Complex.arg_ofReal_of_neg (by linarith : -r < 0)]
  simp [abs_of_pos hr]


end QOU.QBeta.FiveTwoDeformedSaddle

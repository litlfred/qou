import MathlibExt.FiveTwoRogersExtend
import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection
import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection.RogersLDerivSymm
import QOU.Transcendental.QCalculus.ComplexDilogBridge
import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden
import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden.LandenComboOfRealEqZero
import QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary
import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut
import QOU.Core.FiveTwoExtendIdentification

/-!
# `extend` **is** `Re` of the analytic Rogers `L` — **`qou-rstq` item 4, closed**: the archimedean step

The algebraic part of this module lives in `QOU.Core.FiveTwoExtendIdentification` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `liTwo_eq_re_cLiTwoExt` (kept with it, because their statements or proofs are analytic or use it: `cRogersL`, `re_log_mul_log_one_sub`, `re_cRogersL_of_neg`, `extend_eq_re_cRogersL_of_neg`, `re_cRogersL_of_one_lt`, `extend_eq_re_cRogersL_of_one_lt`, `re_cRogersL_of_mem`, `extend_eq_re_cRogersL_of_mem`, `extend_eq_re_cRogersL`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 liTwo_eq_re_cLiTwoExt

Archimedean step: T3 `liTwo_eq_re_cLiTwoExt`. The remaining 8 statement(s) of this file are one per module in the `FiveTwoExtendIdentification/` chain; import `QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ExtendEqReCRogersL` for all of them.
-/

namespace QOU.QBeta.FiveTwoExtendIdentification

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ConstantOffOnePoint FiveTwoRogersExtend
open FiveTwoRogersReflection

/-- The **analytic** Rogers `L`, principal branches. -/
noncomputable def cRogersL (z : ℂ) : ℂ :=
  cLiTwoExt z + Complex.log z * Complex.log (1 - z) / 2

/-- **`LiTwo` on `(0,1)` is `Re` of the continuation.** The corpus's `LiTwo` is a
`tsum`; inside the disc it agrees with `cLiTwo`, which agrees with `cLiTwoExt`. -/
theorem liTwo_eq_re_cLiTwoExt {u : ℝ} (h0 : 0 < u) (h1 : u < 1) :
    QPochhammer.LiTwo u = (cLiTwoExt (u : ℂ)).re := by
  have hnorm : ‖(u : ℂ)‖ < 1 := by
    simpa [Complex.norm_real, Real.norm_eq_abs, abs_of_pos h0] using h1
  rw [cLiTwoExt_eq_cLiTwo hnorm, cLiTwo_ofReal, Complex.ofReal_re]

end QOU.QBeta.FiveTwoExtendIdentification

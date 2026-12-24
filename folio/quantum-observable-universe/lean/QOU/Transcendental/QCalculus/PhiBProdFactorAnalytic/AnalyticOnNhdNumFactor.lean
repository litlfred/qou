import QOU.Transcendental.QCalculus.PhiBProd
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.Constructions

/-!
# `PhiBProdFactorAnalytic`, step 1 of 4: `analyticOnNhd_numFactor`

Split from `QOU.Transcendental.QCalculus.PhiBProdFactorAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdFactorAnalytic.lean`.

Archimedean step: T1 analyticOnNhd_numFactor
-/

open Set Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdFactorAnalytic

/-- **Each numerator factor `1 + q^{2k+1} e^{2πbz}` is entire**: a constant plus the
exponential of an affine function of `z`. -/
theorem analyticOnNhd_numFactor (b : ℂ) (k : ℕ) :
    AnalyticOnNhd ℂ (fun z => numFactor b z k) univ := by
  unfold numFactor
  have hlin : AnalyticOnNhd ℂ (fun z : ℂ => 2 * (Real.pi : ℂ) * b * z) univ := by
    have h : (fun z : ℂ => 2 * (Real.pi : ℂ) * b * z)
        = fun z : ℂ => (2 * (Real.pi : ℂ) * b) * z := by funext z; ring
    rw [h]
    exact AnalyticOnNhd.mul (analyticOnNhd_const (v := 2 * (Real.pi : ℂ) * b)) analyticOnNhd_id
  have hE : AnalyticOnNhd ℂ (fun z : ℂ =>
      (Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * b * z) univ :=
    AnalyticOnNhd.add (analyticOnNhd_const (v := _)) hlin
  exact AnalyticOnNhd.add (analyticOnNhd_const (v := (1 : ℂ))) hE.cexp

end QOU.QBeta.PhiBProdFactorAnalytic

import QOU.Transcendental.QCalculus.PhiBProdFactorAnalytic.AnalyticOnNhdNumFactor

/-!
# `PhiBProdFactorAnalytic`, step 2 of 4: `analyticOnNhd_denFactor`

Split from `QOU.Transcendental.QCalculus.PhiBProdFactorAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdFactorAnalytic.lean`.

Archimedean step: T1 analyticOnNhd_denFactor
-/

open Set Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdFactorAnalytic

/-- **Each denominator (modular-dual) factor is entire.** -/
theorem analyticOnNhd_denFactor (b : ℂ) (k : ℕ) :
    AnalyticOnNhd ℂ (fun z => denFactor b z k) univ := by
  unfold denFactor
  have hlin : AnalyticOnNhd ℂ (fun z : ℂ => 2 * (Real.pi : ℂ) * z / b) univ := by
    have h : (fun z : ℂ => 2 * (Real.pi : ℂ) * z / b)
        = fun z : ℂ => (2 * (Real.pi : ℂ) / b) * z := by funext z; ring
    rw [h]
    exact AnalyticOnNhd.mul (analyticOnNhd_const (v := 2 * (Real.pi : ℂ) / b)) analyticOnNhd_id
  have hE : AnalyticOnNhd ℂ (fun z : ℂ =>
      -((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * z / b) univ :=
    AnalyticOnNhd.add (analyticOnNhd_const (v := _)) hlin
  exact AnalyticOnNhd.add (analyticOnNhd_const (v := (1 : ℂ))) hE.cexp

end QOU.QBeta.PhiBProdFactorAnalytic

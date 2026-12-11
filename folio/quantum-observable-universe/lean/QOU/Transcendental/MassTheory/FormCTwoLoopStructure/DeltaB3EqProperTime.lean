import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.ExpTwoLog

/-!
# `FormCTwoLoopStructure`, step 11 of 12: `deltaB3_eq_properTime`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T2 deltaB3_eq_properTime
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- **`Δ_{B₃}` as a proper-time transform.** For `q > 0`, with `x = 2 log q`,
`Δ_{B₃}(q) = Σ_{n ≥ 1} (1/n) ∫₀^∞ s (e^{−ns} − e^{−n(s+x)}) ds`. -/
theorem deltaB3_eq_properTime {q : ℝ} (hq : 0 < q) :
    deltaB3 q = ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ s in Ioi (0 : ℝ),
        s * (exp (-(((n + 1 : ℕ) : ℝ) * s)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (s + 2 * Real.log q)))) := by
  unfold deltaB3
  congr 1
  funext n
  rw [properTime_term, exp_two_log hq]

end FormCTwoLoopStructure
end QOU.Archimedean

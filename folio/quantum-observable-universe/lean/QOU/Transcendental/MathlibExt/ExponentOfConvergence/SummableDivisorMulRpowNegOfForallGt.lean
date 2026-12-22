import QOU.Transcendental.MathlibExt.ExponentOfConvergence.SummableDivisorMulRpowNeg
import QOU.Transcendental.MathlibExt.ExponentOfConvergence

/-!
# `ExponentOfConvergence`, step 6 of 7: `summable_divisor_mul_rpow_neg_of_forall_gt`

Split from `QOU.Transcendental.MathlibExt.ExponentOfConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_divisor_mul_rpow_neg_of_forall_gt
-/

open Real Metric Set Function

namespace ExponentOfConvergence

open JensenZeroCounting
open HadamardFactorization (IsEntireOfOrderLE)

/-- **Eps-form.** If `f` satisfies `IsEntireOfOrderLE f ρ'` for every `ρ' > ρ` (finite type
at every order above `ρ`, which is the classical "order ≤ ρ" up to the bound near the
origin), then `∑_u ord_u(f)·‖u‖^{−σ}` converges for every `σ > ρ`. -/
theorem summable_divisor_mul_rpow_neg_of_forall_gt {f : ℂ → ℂ} {ρ σ : ℝ}
    (hf : ∀ ρ', ρ < ρ' → IsEntireOfOrderLE f ρ') (hf0 : f 0 ≠ 0) (hρ : 0 ≤ ρ) (hσ : ρ < σ) :
    Summable fun u : ℂ => (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ) :=
  summable_divisor_mul_rpow_neg (hf ((ρ + σ) / 2) (by linarith)) hf0 (by linarith)
    (by linarith)

end ExponentOfConvergence

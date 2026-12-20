import QOU.Transcendental.MathlibExt.ExponentOfConvergence.SummableDivisorMulRpowNegOfForallGt
import QOU.Transcendental.MathlibExt.ExponentOfConvergence

/-!
# `ExponentOfConvergence`, step 7 of 7: `summable_divisor_floor_genus`

Split from `QOU.Transcendental.MathlibExt.ExponentOfConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_divisor_floor_genus
-/

open Real Metric Set Function

namespace ExponentOfConvergence

open JensenZeroCounting
open HadamardFactorization (IsEntireOfOrderLE)

/-- **Genus bound.** With `p = ⌊ρ⌋₊ ≤ ρ`, the series `∑_u ord_u(f)·‖u‖^{−(p+1)}` converges.
So the least `p` for which this series converges (the genus of the zero sequence) is at
most `⌊ρ⌋₊ ≤ ρ`. -/
theorem summable_divisor_floor_genus {f : ℂ → ℂ} {ρ : ℝ} (hf : IsEntireOfOrderLE f ρ)
    (hf0 : f 0 ≠ 0) (hρ : 0 ≤ ρ) :
    ((⌊ρ⌋₊ : ℕ) : ℝ) ≤ ρ ∧
      Summable fun u : ℂ => (zeroDivisor f u : ℝ) * ‖u‖ ^ (-((⌊ρ⌋₊ : ℝ) + 1)) :=
  ⟨Nat.floor_le hρ, summable_divisor_mul_rpow_neg hf hf0 hρ (Nat.lt_floor_add_one ρ)⟩

end ExponentOfConvergence

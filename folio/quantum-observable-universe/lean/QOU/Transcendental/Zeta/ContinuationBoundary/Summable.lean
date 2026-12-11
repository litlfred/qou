import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit
import QOU.Transcendental.Zeta.ContinuationBoundary.SummableEulerMajorant

/-!
# `summable`

One link of `QOU.Transcendental.Zeta.ContinuationBoundary`:
Where analysis enters the continuation of `ζ`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 summable
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set
namespace ContinuationInputs
variable (I : ContinuationInputs)
include I

/-- **Convergence for every `s`**, from (H1) and (H1′) plus algebra: fix `k` with
`Re s + k > 1`; the first `k` terms are finite and the tail is dominated by the Euler majorant
of Sondow's bound. -/
theorem summable (s : ℂ) :
    Summable fun n : ℕ => ‖(1 / 2 : ℂ) ^ (n + 1) * delta n s‖ := by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 - s.re)
  set M : ℕ → ℝ := fun i => (∏ l ∈ Finset.range k, ‖s + l‖) * ((i : ℝ) + 1) ^ (-(s.re + k))
    with hM
  have hM0 : ∀ i, 0 ≤ M i := fun i => mul_nonneg (Finset.prod_nonneg fun _ _ => norm_nonneg _)
    (by positivity)
  have hMs : Summable M := by
    have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-(s.re + k)) :=
      ((Real.summable_one_div_nat_add_rpow 1 (s.re + k)).2 (by linarith)).congr fun i => by
        rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
    exact hp.mul_left _
  refine (summable_nat_add_iff k).1 ?_
  exact ((I.summable_eulerMajorant hM0 hMs).mul_left ((1 / 2 : ℝ) ^ k)).of_nonneg_of_le
    (fun _ => norm_nonneg _) fun j => norm_term_le k (fun i => I.sondow k (by positivity) (by linarith)) j

end ContinuationInputs
end QOU.Transcendental.Zeta.ContinuationBoundary

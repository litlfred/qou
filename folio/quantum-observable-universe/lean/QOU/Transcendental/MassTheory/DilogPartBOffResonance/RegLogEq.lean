import QOU.Transcendental.MassTheory.DilogPartBBranchPhase
import QOU.Transcendental.MassTheory.DilogPartBOffResonance.RegSumSplit

/-!
# The regularised `log Φ_n` with principal logarithms

Bean `qou-icx5`. `regLog x q n` is `log Φ_n(x; q) = -∑ Log (1 - x qᵏ)`, with principal complex
logarithms, minus the pole `log (x qᵏ)` and the phase `iπ` of each negative factor. No free
constant is subtracted. It is real, and equals `-regSum x q n`.
-/

set_option autoImplicit false

namespace QOU.Archimedean
open Finset

/-- `log Φ_n(x; q)` with principal logarithms, less the pole and the phase of each negative
factor. -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
noncomputable def regLog (x q : ℝ) (n : ℕ) : ℂ :=
  -∑ k ∈ range n, (Complex.log ((1 - x * q ^ k : ℝ) : ℂ)
    - if 1 < x * q ^ k then (Real.log (x * q ^ k) : ℂ) + (Real.pi : ℂ) * Complex.I else 0)

/-- **The phases and poles cancel exactly.** -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem regLog_eq (x q : ℝ) (n : ℕ) : regLog x q n = ((-regSum x q n : ℝ) : ℂ) := by
  rw [regLog, regSum, Complex.ofReal_neg, Complex.ofReal_sum]
  refine congrArg _ (sum_congr rfl fun k _ => ?_)
  rcases lt_trichotomy (x * q ^ k) 1 with h | h | h
  · rw [if_neg (not_lt.2 h.le), if_pos h, sub_zero, Complex.ofReal_log (by linarith)]
  · simp [h]
  · rw [if_pos h, if_neg (not_lt.2 h.le), QPochhammer.clog_one_sub_pole_phase_split _ h]
    ring

end QOU.Archimedean

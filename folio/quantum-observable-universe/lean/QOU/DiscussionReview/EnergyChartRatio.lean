/-
  The two energy charts differ by `1/ℏ_q` **by definition**
  (review of the 25 Nov discussion, `docs/audits/2026-12-03-discussion-review.md` T1).

  `E₀ = m_e / (q(q − 1))` (`docs/audits/2026-11-22-energy-scale-cal-map.md`) and
  `E_osc = m_e / (q − 1)²` (`docs/audits/2026-11-25-binding-error-budget.md`). Their ratio is
  `q / (q − 1) = 1 / (1 − q⁻¹) = 1/ℏ_q` for every `q` and every `m`. So the observation
  "`E_osc / E₀ = 10.09 = 1/ℏ_{q₀}`" is a restatement of the two definitions, not evidence that
  the charts are related by a formal-group normalisation. The −89.9 % reading of the `E₀`
  chart is the same ratio again. This theorem is recorded so that the coincidence is not
  rediscovered as a result.

  Pure field identity; `m` is a symbol, no measured value enters.
-/
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace QOU.DiscussionReview

/-- `E_osc / E₀ = 1/ℏ_q` identically, with `ℏ_q = 1 − q⁻¹`. -/
theorem eOsc_div_eZero {K : Type*} [Field K] (m q : K) (hm : m ≠ 0) (hq : q ≠ 0)
    (hq1 : q - 1 ≠ 0) :
    (m / (q - 1) ^ 2) / (m / (q * (q - 1))) = (1 - q⁻¹)⁻¹ := by
  have h : 1 - q⁻¹ = (q - 1) / q := by field_simp
  rw [h]
  field_simp

end QOU.DiscussionReview

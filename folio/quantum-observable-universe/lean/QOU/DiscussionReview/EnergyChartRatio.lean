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

  Pure ring identity (over a field, `x⁻¹` and `a / b` are `Ring.inverse x`, `a * Ring.inverse b`); `m` is a symbol, no measured value enters.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.DiscussionReview

/-- `Ring.inverse a = b` as soon as `a * b = 1`. -/
theorem inverse_eq_of_mul_eq_one {K : Type*} [CommRing K] {a b : K} (h : a * b = 1) :
    Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Kˣ)

/-- `E_osc / E₀ = 1/ℏ_q` identically, with `ℏ_q = 1 − q⁻¹`. -/
theorem eOsc_div_eZero {K : Type*} [CommRing K] (m q : K) (hm : IsUnit m) (hq : IsUnit q)
    (hq1 : IsUnit (q - 1)) :
    (m * Ring.inverse ((q - 1) ^ 2)) * Ring.inverse (m * Ring.inverse (q * (q - 1))) =
      Ring.inverse (1 - Ring.inverse q) := by
  have h0 : m * Ring.inverse m = 1 := Ring.mul_inverse_cancel _ hm
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have h2 : (q - 1) * Ring.inverse (q - 1) = 1 := Ring.mul_inverse_cancel _ hq1
  have hA : Ring.inverse (1 - Ring.inverse q) = q * Ring.inverse (q - 1) :=
    inverse_eq_of_mul_eq_one (by linear_combination h2 - Ring.inverse (q - 1) * h1)
  have hB : Ring.inverse (m * Ring.inverse (q * (q - 1))) = Ring.inverse m * (q * (q - 1)) := by
    apply inverse_eq_of_mul_eq_one
    rw [Ring.mul_inverse_rev]
    linear_combination (q^2*(Ring.inverse (q - 1))*(Ring.inverse q) - q*(Ring.inverse (q - 1))*(Ring.inverse q)) * h0 + (q*(Ring.inverse (q - 1)) - (Ring.inverse (q - 1))) * h1 + (1) * h2
  rw [hA, hB, ← Ring.inverse_pow]
  linear_combination (q^2*(Ring.inverse (q - 1))^2 - q*(Ring.inverse (q - 1))^2) * h0 + (q*(Ring.inverse (q - 1))) * h2

end QOU.DiscussionReview

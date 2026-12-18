import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Crossing weights from the convention-D Markov trace (prereg Addendum 13)

In `H₂(q)` with `σ² = hσ + 1`, `h = q − q⁻¹`, the Markov trace `τ` has `τ(1) = 1` and
`τ(σ) = z`. Because `σ⁻¹ = σ − h`, `τ(σ⁻¹) = z − h`. We take convention D, `z = q³/(q² + 1)`.

* `trSigma_eq`, `trSigmaInv_eq`: `τ(σ) = q²/[2]`, `τ(σ⁻¹) = q⁻²/[2]`.
* `pairSkein_eq_trace`: the convention-D pair-Skein weights of issue #8923 are exactly these two
  trace values.
* `crossing_sum_eq`: `τ(σ) + τ(σ⁻¹) = (q² + q⁻²)/[2]`.
* `channel_y2_eq`, `channel_y11_eq`, `channel_sum`: the trace weights of the two channels are
  `[3]/[2]²` and `1/[2]²`, and they sum to `τ(1) = 1`.
* `crossing_sum_ne_one_D`, `crossing_sum_ne_one_q`: for real `q > 0`, `q ≠ 1`, the crossing-element
  weights do not sum to `1` at `z = z_D`, nor at `z = q`.

No measured value appears here.
-/

namespace QOU.QBeta.CrossingTraceWeights

section Generic

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- Convention-D Markov parameter `z_D = q³/(q² + 1)`. -/
noncomputable def zD (q : R) : R := q ^ 3 * ri (q ^ 2 + 1)

/-- `τ(σ)` for a Markov parameter `z`. -/
def trSigma (z : R) : R := z

/-- `τ(σ⁻¹) = τ(σ − h) = z − (q − q⁻¹)`. -/
noncomputable def trSigmaInv (q z : R) : R := z - (q - ri q)

/-- Weight of the symmetric channel: from `τ(1) = y₂ + y₁₁` and `τ(σ) = q y₂ − q⁻¹ y₁₁`. -/
noncomputable def y2 (q z : R) : R := (z + ri q) * ri (q + ri q)

/-- Weight of the antisymmetric channel, `1 − y₂`. -/
noncomputable def y11 (q z : R) : R := 1 - y2 q z

theorem channel_sum (q z : R) : y2 q z + y11 q z = 1 := by
  unfold y11; ring

/-- `[2]⁻¹ = q/(q² + 1)` for `q` and `q² + 1` units. -/
theorem inv_qTwo (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    ri (q + ri q) = q * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  have h : (q + ri q) * (q * ri (q ^ 2 + 1)) = 1 := by
    linear_combination (norm := ring1) e2 + ri (q ^ 2 + 1) * e
  have hu : IsUnit (q + ri q) := IsUnit.of_mul_eq_one (a := _) _ h
  calc ri (q + ri q) = ri (q + ri q) * ((q + ri q) * (q * ri (q ^ 2 + 1))) := by
        rw [h, mul_one]
    _ = q * ri (q ^ 2 + 1) := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hu, one_mul]

/-- The channel weights reproduce `τ(σ)` from the eigenvalues `q`, `−q⁻¹`. -/
theorem channel_trSigma (q z : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    q * y2 q z - ri q * y11 q z = trSigma z := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  unfold y11 y2 trSigma
  rw [inv_qTwo q hq hq2]
  linear_combination (z + ri q) * e2 + (z + ri q) * ri (q ^ 2 + 1) * e

theorem trSigma_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    trSigma (zD q) = q ^ 2 * ri (q + ri q) := by
  unfold trSigma zD
  rw [inv_qTwo q hq hq2]
  ring

theorem trSigmaInv_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    trSigmaInv q (zD q) = ri q ^ 2 * ri (q + ri q) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  unfold trSigmaInv zD
  rw [inv_qTwo q hq hq2]
  linear_combination (q - ri q) * e2 + (ri (q ^ 2 + 1) * q - ri q * ri (q ^ 2 + 1)) * e

/-- The #8923 pair-Skein crossing mass is `τ(σ) μ_a + τ(σ⁻¹) μ_b`. -/
theorem pairSkein_eq_trace (q μa μb : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (q ^ 2 * μa + ri q ^ 2 * μb) * ri (q + ri q)
      = trSigma (zD q) * μa + trSigmaInv q (zD q) * μb := by
  rw [trSigma_eq q hq hq2, trSigmaInv_eq q hq hq2]
  ring

theorem crossing_sum_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    trSigma (zD q) + trSigmaInv q (zD q) = (q ^ 2 + ri q ^ 2) * ri (q + ri q) := by
  rw [trSigma_eq q hq hq2, trSigmaInv_eq q hq hq2]
  ring

theorem channel_y2_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    y2 q (zD q) = (q ^ 2 + 1 + ri q ^ 2) * ri (q + ri q) ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  unfold y2 zD
  rw [inv_qTwo q hq hq2]
  linear_combination (-1 - ((q ^ 2 + 1) * ri (q ^ 2 + 1) - 1 + ri (q ^ 2 + 1) * (q * ri q - 1)) + q ^ 2 * ri (q ^ 2 + 1)) * e2 + (-ri (q ^ 2 + 1) - ((q ^ 2 + 1) * ri (q ^ 2 + 1) - 1 + ri (q ^ 2 + 1) * (q * ri q - 1)) * ri (q ^ 2 + 1) + 2 * q ^ 2 * ri (q ^ 2 + 1) ^ 2) * e

theorem channel_y11_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    y11 q (zD q) = 1 * ri (q + ri q) ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  unfold y11
  rw [channel_y2_eq q hq hq2, inv_qTwo q hq hq2]
  linear_combination (-2 - ((q ^ 2 + 1) * ri (q ^ 2 + 1) - 1 + ri (q ^ 2 + 1) * (q * ri q - 1))) * e2 + ((-2 - ((q ^ 2 + 1) * ri (q ^ 2 + 1) - 1 + ri (q ^ 2 + 1) * (q * ri q - 1))) * ri (q ^ 2 + 1) + 2 * q ^ 2 * ri (q ^ 2 + 1) ^ 2) * e

/-- At the other admissible root `z = q`, the crossing weights sum to `[2] = q + q⁻¹`. -/
theorem crossing_sum_at_q (q : R) :
    trSigma q + trSigmaInv q q = q + ri q := by
  unfold trSigma trSigmaInv; ring

end Generic

section Real

/-- For real `q > 0`, `q ≠ 1`, `[2]_q > 2`. -/
theorem two_lt_qint (q : ℝ) (hq : 0 < q) (h1 : q ≠ 1) : 2 < q + q⁻¹ := by
  have e := mul_inv_cancel₀ hq.ne'
  have : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by
    rw [div_eq_mul_inv]; linear_combination (2 - q) * e
  have hp : 0 < (q - 1) ^ 2 := by
    have : q - 1 ≠ 0 := sub_ne_zero.mpr h1
    positivity
  have : 0 < q + q⁻¹ - 2 := by rw [this]; positivity
  linarith

/-- Convention D: the crossing-element trace weights do not sum to `1` for `q > 0`, `q ≠ 1`. -/
theorem crossing_sum_ne_one_D (q : ℝ) (hq : 0 < q) (h1 : q ≠ 1) :
    trSigma (zD q) + trSigmaInv q (zD q) ≠ 1 := by
  rw [crossing_sum_eq q hq.ne'.isUnit (by positivity : (0:ℝ) < q ^ 2 + 1).ne'.isUnit]
  simp only [Ring.inverse_eq_inv']
  rw [← div_eq_mul_inv]
  have hs : 0 < q + q⁻¹ := by positivity
  have h2 := two_lt_qint q hq h1
  intro h
  rw [div_eq_one_iff_eq hs.ne'] at h
  have key : q ^ 2 + q⁻¹ ^ 2 - (q + q⁻¹) = ((q + q⁻¹) - 2) * ((q + q⁻¹) + 1) := by
    linear_combination (-2 : ℝ) * mul_inv_cancel₀ hq.ne'
  rw [h, sub_self] at key
  have : 0 < ((q + q⁻¹) - 2) * ((q + q⁻¹) + 1) := by
    apply mul_pos <;> linarith
  linarith

/-- The other admissible root `z = q`: the sum is `[2]_q > 2`, so not `1`. -/
theorem crossing_sum_ne_one_q (q : ℝ) (hq : 0 < q) (h1 : q ≠ 1) :
    trSigma q + trSigmaInv q q ≠ 1 := by
  rw [crossing_sum_at_q, Ring.inverse_eq_inv']
  have := two_lt_qint q hq h1
  linarith

end Real

end QOU.QBeta.CrossingTraceWeights
